From: "Phillip North" <pnorth@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd: validate resource-control values
Date: Fri, 13 Nov 2026 09:42:46 +0000
Message-ID: <587581.patch.c18733e5347c@nixpkgs.nixlore.dev>
In-Reply-To: <587581@nixpkgs.nixlore.dev>
References: <587581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587581/commits/c18733e5347c86c3b539b8385242d66839eeb487
X-GitHub-Login: pnorth1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd logs and then ignores a resource-control value it cannot
parse, so `MemoryMax = "13GB"` leaves the unit running with no memory
limit at all, and nothing fails until the machine runs out of memory.
Check these values while the configuration is evaluated.

The checks mirror systemd's parsers: parse_size() for sizes, one or
more terms with suffixes in descending order; parse_permyriad() for
percentages, with no leading zeros and at most two decimal places,
capped at 100% except for CPUQuota; and the per-setting range checks
that reject zero and a soft rlimit above the hard one. Values are
checked as toOption renders them, one per list element. An empty
assignment resets the setting and is still accepted.

Also attaches checks to socketConfig, mountConfig and sliceConfig,
which had none: resource control applies to those unit types too, and
sliceConfig's own example sets MemoryMax.

Assisted-by: Claude Code with Claude Opus 5 and Claude Opus 5.5 (claude-opus-5, claude-opus-5-5)
---
 .../manual/release-notes/rl-2611.section.md   |   5 +
 nixos/lib/systemd-lib.nix                     | 127 ++++++++++++++++++
 nixos/lib/systemd-unit-options.nix            |  90 ++++++++++---
 3 files changed, 200 insertions(+), 22 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3f48d6958826..2d08d5d17dc0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -261,6 +261,11 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- The `MemoryMax`, `CPUQuota`, `TasksMax` and byte-based `Limit*` settings in `serviceConfig`, `socketConfig`, `mountConfig` and `sliceConfig` are now validated.
+  systemd logs and then ignores a value it cannot parse, so `MemoryMax = "13GB"` (the suffix is `G`) used to leave the unit with no memory limit; such values now fail evaluation.
+  Values systemd rejects as out of range fail too: percentages above 100% except for `CPUQuota`, more than two decimal places, `0` for `MemoryMax`, `MemoryHigh`, `CPUQuota` and `TasksMax`, and a soft `Limit*` above the hard one.
+  Use `"infinity"` rather than `"unlimited"`.
+
 - Nixpkgs no longer includes the Python package `garth`.
   Garmin changed its authentication flow, breaking new logins, and [upstream no longer maintains Garth](https://github.com/matin/garth#readme).
   Existing sessions can continue to work until their tokens expire.
diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 7e27df3732f9..163f544ed152 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -133,6 +133,133 @@ rec {
       attr ? ${name} && !isByteFormat attr.${name}
     ) "Systemd ${group} field `${name}' must be in byte format [0-9]+[KMGT].";
 
+  # The parsers below mirror systemd's, because systemd reports a resource
+  # control value it cannot parse and then ignores it, leaving the unit with no
+  # limit at all.
+
+  # parse_size() with base 1024: one or more terms, each a number with an
+  # optional fraction and a suffix, suffixes in strictly descending order. So
+  # "1G500M" parses, "13GB" and "500M1G" do not. Fractions are truncated per
+  # term. Returns the size in bytes, or null if systemd would reject it.
+  parseSystemdSize =
+    s:
+    let
+      # E down to K are powers of 1024; B and a bare number are bytes.
+      units = lib.imap0 (i: suffix: {
+        inherit suffix;
+        factor = lib.foldl' (f: _: f * 1024.0) 1.0 (lib.range 1 (6 - i));
+      }) (lib.stringToCharacters "EPTGMKB" ++ [ "" ]);
+      term = suffix: "( *([0-9]+)(\\.([0-9]*))? *${suffix})?";
+      m = match (concatMapStrings (u: term u.suffix) units) s;
+      # Each term contributes four captures: whole term, integer, dot, fraction.
+      termValue =
+        i: u:
+        let
+          int = elemAt m (i * 4 + 1);
+          frac = elemAt m (i * 4 + 3);
+          fraction = if frac == null || frac == "" then 0.0 else builtins.fromJSON "0.${frac}";
+        in
+        if int == null then null else toIntBase10 int * u.factor + builtins.floor (fraction * u.factor);
+      values = filter (v: v != null) (lib.imap0 termValue units);
+    in
+    if m == null || values == [ ] then null else lib.foldl' builtins.add 0 values;
+
+  # parse_permyriad_unbounded(): a whole number of ‱, or a percentage or
+  # permille with at most two or one decimal places respectively, without
+  # leading zeros. Returns the value in permyriad, or null.
+  parseSystemdPermyriad =
+    s:
+    let
+      int = "(0|[1-9][0-9]*)";
+      whole = match "${int}‱" s;
+      permille = match "${int}(\\.([0-9]))?‰" s;
+      percent = match "${int}(\\.([0-9]{1,2}))?%" s;
+      decimals = d: if d == null then 0 else toIntBase10 d * (if stringLength d == 1 then 10 else 1);
+    in
+    if whole != null then
+      toIntBase10 (head whole)
+    else if permille != null then
+      toIntBase10 (head permille) * 10
+      + (if elemAt permille 2 == null then 0 else toIntBase10 (elemAt permille 2))
+    else if percent != null then
+      toIntBase10 (head percent) * 100 + decimals (elemAt percent 2)
+    else
+      null;
+
+  # config_parse_memory_limit(): a percentage of physical memory up to 100%,
+  # else a size. Zero is out of range except for the minimum and swap settings.
+  isSystemdMemoryLimit =
+    allowZero: s:
+    let
+      permyriad = parseSystemdPermyriad s;
+      size = parseSystemdSize s;
+    in
+    s == "infinity"
+    || (
+      if permyriad != null && permyriad <= 10000 then
+        allowZero || permyriad > 0
+      else
+        size != null && (allowZero || size > 0)
+    );
+
+  # config_parse_cpu_quota(): an unbounded, strictly positive percentage.
+  isSystemdCPUQuota =
+    s:
+    let
+      permyriad = parseSystemdPermyriad s;
+    in
+    permyriad != null && permyriad > 0;
+
+  # config_parse_tasks_max(): a percentage up to 100%, a positive integer or
+  # "infinity".
+  isSystemdTasksMax =
+    s:
+    let
+      permyriad = parseSystemdPermyriad s;
+    in
+    s == "infinity" || (permyriad != null && permyriad <= 10000) || match "[1-9][0-9]*" s != null;
+
+  # rlimit_parse(): a size or "infinity", optionally as soft:hard with the soft
+  # limit no higher than the hard one.
+  isSystemdRlimitSize =
+    s:
+    let
+      parts = lib.splitString ":" s;
+      value = p: if p == "infinity" then 1.0e30 else parseSystemdSize p;
+      values = map value parts;
+    in
+    lib.length parts <= 2
+    && all (v: v != null) values
+    && (lib.length values == 1 || head values <= lib.last values);
+
+  # Settings are written one `Name=value` line per list element, each formatted
+  # with toOption, so check exactly those strings. An empty assignment is left
+  # alone: it resets the setting rather than dropping a limit.
+  assertResourceControl =
+    isValid: expected: name: group: attr:
+    optional (
+      attr ? ${name}
+      && !all (
+        v:
+        let
+          rendered = toOption v;
+        in
+        rendered == "" || isValid rendered
+      ) (lib.toList attr.${name})
+    ) "Systemd ${group} field `${name}' must be ${expected}.";
+
+  systemdSizeDoc = "a size in bytes with K/M/G/T/P/E suffixes (base 1024)";
+
+  assertMemoryFormat = assertResourceControl (isSystemdMemoryLimit true) ''${systemdSizeDoc}, a percentage of physical memory up to 100%, or "infinity"'';
+
+  assertMemoryMaxFormat = assertResourceControl (isSystemdMemoryLimit false) ''a non-zero ${systemdSizeDoc}, a non-zero percentage of physical memory up to 100%, or "infinity"'';
+
+  assertCPUQuotaFormat = assertResourceControl isSystemdCPUQuota "a positive percentage with at most two decimal places, which may exceed 100%";
+
+  assertTasksMaxFormat = assertResourceControl isSystemdTasksMax ''a positive integer, a percentage up to 100%, or "infinity"'';
+
+  assertRlimitSizeFormat = assertResourceControl isSystemdRlimitSize ''${systemdSizeDoc} or "infinity", optionally as a soft:hard pair with the soft limit no higher than the hard one'';
+
   toIntBaseDetected =
     value:
     assert (match "[0-9]+|0x[0-9a-fA-F]+" value) != null;
diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index 1a3098ccade5..e4e8a0ac8748 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -2,6 +2,11 @@
 
 let
   inherit (systemdUtils.lib)
+    assertCPUQuotaFormat
+    assertMemoryFormat
+    assertMemoryMaxFormat
+    assertRlimitSizeFormat
+    assertTasksMaxFormat
     assertValueOneOf
     checkUnitConfig
     makeJobScript
@@ -23,27 +28,68 @@ let
     types
     ;
 
-  checkService = checkUnitConfig "Service" [
-    (assertValueOneOf "Type" [
-      "exec"
-      "simple"
-      "forking"
-      "oneshot"
-      "dbus"
-      "notify"
-      "notify-reload"
-      "idle"
-    ])
-    (assertValueOneOf "Restart" [
-      "no"
-      "on-success"
-      "on-failure"
-      "on-abnormal"
-      "on-abort"
-      "always"
-    ])
+  # systemd.resource-control(5) applies to service, socket, mount, swap, slice
+  # and scope units.
+  resourceControlChecks = [
+    (assertMemoryFormat "MemoryMin")
+    (assertMemoryFormat "MemoryLow")
+    (assertMemoryMaxFormat "MemoryHigh")
+    (assertMemoryMaxFormat "MemoryMax")
+    (assertMemoryFormat "MemorySwapMax")
+    (assertMemoryFormat "MemoryZSwapMax")
+    (assertMemoryFormat "StartupMemoryLow")
+    (assertMemoryMaxFormat "StartupMemoryHigh")
+    (assertMemoryMaxFormat "StartupMemoryMax")
+    (assertMemoryFormat "StartupMemorySwapMax")
+    (assertMemoryFormat "StartupMemoryZSwapMax")
+    (assertCPUQuotaFormat "CPUQuota")
+    (assertTasksMaxFormat "TasksMax")
   ];
 
+  # The byte-based resource limits of systemd.exec(5). The remaining ones take
+  # counts or time spans rather than sizes.
+  rlimitChecks = [
+    (assertRlimitSizeFormat "LimitAS")
+    (assertRlimitSizeFormat "LimitCORE")
+    (assertRlimitSizeFormat "LimitDATA")
+    (assertRlimitSizeFormat "LimitFSIZE")
+    (assertRlimitSizeFormat "LimitMEMLOCK")
+    (assertRlimitSizeFormat "LimitMSGQUEUE")
+    (assertRlimitSizeFormat "LimitRSS")
+    (assertRlimitSizeFormat "LimitSTACK")
+  ];
+
+  checkSlice = checkUnitConfig "Slice" resourceControlChecks;
+
+  checkSocket = checkUnitConfig "Socket" (resourceControlChecks ++ rlimitChecks);
+
+  checkMount = checkUnitConfig "Mount" (resourceControlChecks ++ rlimitChecks);
+
+  checkService = checkUnitConfig "Service" (
+    resourceControlChecks
+    ++ rlimitChecks
+    ++ [
+      (assertValueOneOf "Type" [
+        "exec"
+        "simple"
+        "forking"
+        "oneshot"
+        "dbus"
+        "notify"
+        "notify-reload"
+        "idle"
+      ])
+      (assertValueOneOf "Restart" [
+        "no"
+        "on-success"
+        "on-failure"
+        "on-abnormal"
+        "on-abort"
+        "always"
+      ])
+    ]
+  );
+
 in
 rec {
 
@@ -654,7 +700,7 @@ rec {
         example = {
           ListenStream = "/run/my-socket";
         };
-        type = types.attrsOf unitOption;
+        type = types.addCheck (types.attrsOf unitOption) checkSocket;
         description = ''
           Each attribute in this set specifies an option in the
           `[Socket]` section of the unit.  See
@@ -785,7 +831,7 @@ rec {
         example = {
           DirectoryMode = "0775";
         };
-        type = types.attrsOf unitOption;
+        type = types.addCheck (types.attrsOf unitOption) checkMount;
         description = ''
           Each attribute in this set specifies an option in the
           `[Mount]` section of the unit.  See
@@ -860,7 +906,7 @@ rec {
         example = {
           MemoryMax = "2G";
         };
-        type = types.attrsOf unitOption;
+        type = types.addCheck (types.attrsOf unitOption) checkSlice;
         description = ''
           Each attribute in this set specifies an option in the
           `[Slice]` section of the unit.  See
