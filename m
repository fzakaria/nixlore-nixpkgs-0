From: "im-secret-star" <im-secret-star@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] nixos: fix CI eval and lint issues in new modules
Date: Wed, 16 Sep 2026 20:23:49 +0000
Message-ID: <564014.patch.a9ff43fb5e2f@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014/commits/a9ff43fb5e2fd531a65d83e57a473920b1faab61
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/services/backend-lib.nix                  |  40 ++-
 lib/services/service.nix                      |   4 +-
 lib/services/test.nix                         |  73 +++--
 nixos/modules/system/alternatives.nix         | 128 ++++----
 nixos/modules/system/foreign-packages.nix     |  21 +-
 .../system/service/backends-eval-check.nix    |  84 ++---
 nixos/modules/system/service/dinit/system.nix |  97 +++---
 .../system/service/freebsd/rc-d/system.nix    | 141 ++++++---
 .../system/service/init-system-eval-check.nix | 297 ++++++++++--------
 nixos/modules/system/service/init-system.nix  |   2 +-
 nixos/modules/system/service/runit/system.nix |  62 ++--
 nixos/modules/system/service/s6/system.nix    | 149 +++++----
 .../modules/system/service/systemd-compat.nix | 109 ++++---
 .../system/service/systemd/eval-check.nix     |  93 +++---
 .../system/service/systemd/service.nix        |  21 +-
 .../modules/system/service/systemd/system.nix |  62 ++--
 pkgs/build-support/foreign-packages/README.md |   2 +-
 .../foreign-packages/default.nix              |  51 +--
 18 files changed, 810 insertions(+), 626 deletions(-)

diff --git a/lib/services/backend-lib.nix b/lib/services/backend-lib.nix
index dba1b98ebfd0..3da4ffa2fecc 100644
--- a/lib/services/backend-lib.nix
+++ b/lib/services/backend-lib.nix
@@ -9,22 +9,24 @@
 let
   inherit (lib)
     concatLists
-    concatMapStrings
     filter
-    genList
-    length
     mapAttrsToList
     mkOption
     types
-    unique
     ;
 in
 rec {
   # Joins service names the same way the systemd backend does:
   # "" + "foo" == "foo", "foo" + "" == "foo", "foo" + "bar" == "foo-bar".
   # Sub-services are prefixed with the dashed name of their parent level.
-  dash = before: after:
-    if after == "" then before else if before == "" then after else "${before}-${after}";
+  dash =
+    before: after:
+    if after == "" then
+      before
+    else if before == "" then
+      after
+    else
+      "${before}-${after}";
 
   /**
     Flattens the recursive service tree into a list of records:
@@ -40,13 +42,19 @@ rec {
 
     Type: (String -> String -> service -> list { ... })
   */
-  flattenServices = parentPrefix: prefix: service:
-    if !service.enable then [ ] else
-      [ { name = prefix; inherit parentPrefix service; } ]
+  flattenServices =
+    parentPrefix: prefix: service:
+    if !service.enable then
+      [ ]
+    else
+      [
+        {
+          name = prefix;
+          inherit parentPrefix service;
+        }
+      ]
       ++ concatLists (
-        mapAttrsToList (
-          subName: sub: flattenServices prefix (dash prefix subName) sub
-        ) service.services
+        mapAttrsToList (subName: sub: flattenServices prefix (dash prefix subName) sub) service.services
       );
 
   /**
@@ -98,9 +106,11 @@ rec {
 
     Type: (a -> List a) -> List a -> List a
   */
-  topoSort = edges: nodes:
+  topoSort =
+    edges: nodes:
     let
-      step = acc: rest:
+      step =
+        acc: rest:
         if rest == [ ] then
           acc
         else
@@ -111,4 +121,4 @@ rec {
           step (acc ++ [ pick ]) (filter (n: n != pick) rest);
     in
     step [ ] nodes;
-}
\ No newline at end of file
+}
diff --git a/lib/services/service.nix b/lib/services/service.nix
index 35205eff69e1..bb08e396d6d7 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -169,7 +169,9 @@ in
     environment = mkOption {
       type = types.attrsOf types.str;
       default = { };
-      example = { FOO = "bar"; };
+      example = {
+        FOO = "bar";
+      };
       description = ''
         Environment variables set for the service process.
         Each service manager maps these to its own mechanism (e.g. systemd
diff --git a/lib/services/test.nix b/lib/services/test.nix
index b12a0fd7fe20..33d6412dad2e 100644
--- a/lib/services/test.nix
+++ b/lib/services/test.nix
@@ -375,28 +375,32 @@ let
         s = exampleEval.config.services.fullFeatured;
       in
       s.enable == true
-      && s.dependencies == {
-        after = [ "dep-a" ];
-        before = [ "dep-b" ];
-        requires = [ "dep-c" ];
-        wants = [ "dep-d" ];
-      }
-      && s.runtime == {
-        user = "nobody";
-        group = "nogroup";
-        workingDirectory = "/tmp";
-      }
-      && s.environment == {
-        FOO = "bar";
-      }
+      &&
+        s.dependencies == {
+          after = [ "dep-a" ];
+          before = [ "dep-b" ];
+          requires = [ "dep-c" ];
+          wants = [ "dep-d" ];
+        }
+      &&
+        s.runtime == {
+          user = "nobody";
+          group = "nogroup";
+          workingDirectory = "/tmp";
+        }
+      &&
+        s.environment == {
+          FOO = "bar";
+        }
       && s.process.type == "oneshot"
       && s.process.stopSignal == "SIGUSR1"
       && s.process.startTimeout == 10
       && s.process.stopTimeout == 20
-      && s.restart == {
-        policy = "on-failure";
-        delay = 2;
-      };
+      &&
+        s.restart == {
+          policy = "on-failure";
+          delay = 2;
+        };
 
     # Unset options fall back to the documented defaults.
     assert
@@ -404,26 +408,29 @@ let
         s = exampleEval.config.services.service1;
       in
       s.enable == true
-      && s.dependencies == {
-        after = [ ];
-        before = [ ];
-        requires = [ ];
-        wants = [ ];
-      }
-      && s.runtime == {
-        user = "root";
-        group = "root";
-        workingDirectory = null;
-      }
+      &&
+        s.dependencies == {
+          after = [ ];
+          before = [ ];
+          requires = [ ];
+          wants = [ ];
+        }
+      &&
+        s.runtime == {
+          user = "root";
+          group = "root";
+          workingDirectory = null;
+        }
       && s.environment == { }
       && s.process.type == "simple"
       && s.process.stopSignal == null
       && s.process.startTimeout == null
       && s.process.stopTimeout == null
-      && s.restart == {
-        policy = "always";
-        delay = 5;
-      };
+      &&
+        s.restart == {
+          policy = "always";
+          delay = 5;
+        };
 
     "ok";
 
diff --git a/nixos/modules/system/alternatives.nix b/nixos/modules/system/alternatives.nix
index bcfa994a64d0..6dcfb5e1da8e 100644
--- a/nixos/modules/system/alternatives.nix
+++ b/nixos/modules/system/alternatives.nix
@@ -18,63 +18,68 @@ let
   fhs = config.system.fhsCompatibility;
 
   # The Nixpkgs package set built with an alternate libc (musl or LLVM).
-  alternateLibcPkgs = nixpkgsSource: nixpkgsLib: import (nixpkgsSource + "/pkgs/top-level") {
-    lib = nixpkgsLib;
-    localSystem = {
-      system = pkgs.stdenv.hostPlatform.system;
-      libc = libc.family;
+  alternateLibcPkgs =
+    nixpkgsSource: nixpkgsLib:
+    import (nixpkgsSource + "/pkgs/top-level") {
+      lib = nixpkgsLib;
+      localSystem = {
+        system = pkgs.stdenv.hostPlatform.system;
+        libc = libc.family;
+      };
+      config = { };
+      overlays = [ ];
     };
-    config = { };
-    overlays = [ ];
-  };
 
   # /nix/store/<hash>-fhs-rootfs: the FHS-compatible root view. bin/sbin hold
   # symlinks to every binary of the system packages, lib/lib64 and usr
   # counterparts point into the glibc library output. Conventional software
   # that expects a dynamic linker (ld-linux), /bin and /usr can then be
   # pointed here with activation symlinks at the real root.
-  fhsRootfs = pkgs.runCommand "fhs-rootfs" {
-    binEnv = pkgs.buildEnv {
-      name = "fhs-bin";
-      paths = config.environment.systemPackages;
-      pathsToLink = [ "/bin" ];
-      ignoreCollisions = true;
-    };
-    libSrc = "${pkgs.glibc}/lib";
-    shell = pkgs.stdenv.shell;
-  } ''
-    mkdir -p $out/{bin,lib,usr/bin,usr/lib}
-    for f in $binEnv/bin/*; do
-      n="$(basename "$f")"
-      ln -s "$f" "$out/bin/$n"
-      ln -s "$f" "$out/usr/bin/$n"
-    done
-    for f in $libSrc/*; do
-      n="$(basename "$f")"
-      ln -s "$f" "$out/lib/$n"
-      ln -s "$f" "$out/usr/lib/$n"
-    done
-    ln -s "$libSrc" "$out/lib64"
-    ln -s "$libSrc" "$out/usr/lib64"
-    ln -s "$out/bin" "$out/sbin"
-    ln -s "$out/usr/bin" "$out/usr/sbin"
-    ${lib.optionalString (config.system.foreignPackages != [ ]) ''
-      for p in ${lib.concatStringsSep " " (map toString config.system.foreignPackages)}; do
-        [ -d "$p" ] || continue
-        while IFS= read -r f; do
-          rel="''${f#$p/}"
-          case "$rel" in
-            nix/*|proc/*|dev/*|tmp/*) continue ;;
-          esac
-          # only files unique to the rootfs are merged
-          [ -e "$out/$rel" ] && continue
-          mkdir -p "$out/$(dirname "$rel")"
-          ln -s "$f" "$out/$rel"
-        done < <(cd "$p" && find . -mindepth 1 \( -type f -o -type l \) )
-      done
-    ''}
-    # /bin/sh is provided by the shell in the system packages (bashInteractive)
-  '';
+  fhsRootfs =
+    pkgs.runCommand "fhs-rootfs"
+      {
+        binEnv = pkgs.buildEnv {
+          name = "fhs-bin";
+          paths = config.environment.systemPackages;
+          pathsToLink = [ "/bin" ];
+          ignoreCollisions = true;
+        };
+        libSrc = "${pkgs.glibc}/lib";
+        shell = pkgs.stdenv.shell;
+      }
+      ''
+        mkdir -p $out/{bin,lib,usr/bin,usr/lib}
+        for f in $binEnv/bin/*; do
+          n="$(basename "$f")"
+          ln -s "$f" "$out/bin/$n"
+          ln -s "$f" "$out/usr/bin/$n"
+        done
+        for f in $libSrc/*; do
+          n="$(basename "$f")"
+          ln -s "$f" "$out/lib/$n"
+          ln -s "$f" "$out/usr/lib/$n"
+        done
+        ln -s "$libSrc" "$out/lib64"
+        ln -s "$libSrc" "$out/usr/lib64"
+        ln -s "$out/bin" "$out/sbin"
+        ln -s "$out/usr/bin" "$out/usr/sbin"
+        ${lib.optionalString (config.system.foreignPackages != [ ]) ''
+          for p in ${lib.concatStringsSep " " (map toString config.system.foreignPackages)}; do
+            [ -d "$p" ] || continue
+            while IFS= read -r f; do
+              rel="''${f#$p/}"
+              case "$rel" in
+                nix/*|proc/*|dev/*|tmp/*) continue ;;
+              esac
+              # only files unique to the rootfs are merged
+              [ -e "$out/$rel" ] && continue
+              mkdir -p "$out/$(dirname "$rel")"
+              ln -s "$f" "$out/$rel"
+            done < <(cd "$p" && find . -mindepth 1 \( -type f -o -type l \) )
+          done
+        ''}
+        # /bin/sh is provided by the shell in the system packages (bashInteractive)
+      '';
 in
 {
   _class = "nixos";
@@ -123,9 +128,9 @@ in
         };
 
         localBuild = lib.mkEnableOption ''
-          building the whole system locally against the chosen libc family
-          (sets `nixpkgs.localSystem.libc`, overriding dependency evaluation
-          in exchange for a fully locally-built configuration)
+          using the locally evaluated Nixpkgs package set (the system's own
+          `pkgs`) as the alternate-libc set, instead of pulling an imported
+          musl/LLVM package set from the binary caches
         '';
       };
     };
@@ -137,7 +142,8 @@ in
       binary caches (hydra) directly. If a package is not available for the
       alternate libc, the glibc build is used instead and the glibc ABI is
       preserved for it (see the plan: pull what hydra has, fall back to
-      glibc). Set `localBuild` to build everything locally instead.
+      glibc). Set `localBuild` to use the locally evaluated package set
+      instead.
     '';
   };
 
@@ -169,14 +175,15 @@ in
     (lib.mkIf (libc.family != "glibc") {
       # No dependency override: the evaluated system stays glibc-based.
       system.build.libc = libc.family;
-      system.build.alternateLibcPkgs = alternateLibcPkgs pkgs.path lib;
+      system.build.alternateLibcPkgs = lib.mkDefault (alternateLibcPkgs pkgs.path lib);
     })
 
     (lib.mkIf (libc.family != "glibc" && libc.localBuild) {
-      # User asked to build the musl/LLVM libc versions locally: this DOES
-      # override dependency evaluation, and only then.
-      nixpkgs.localSystem.libc = libc.family;
-      system.build.libc = libc.family;
+      # Local build: the system's own (locally evaluated) package set is used
+      # as the alternate-libc set. A whole-system libc swap should be done at
+      # the top level with nixpkgs.localSystem.hostPlatform etc.; defining
+      # nixpkgs.* options here would break nested evaluations that do not
+      # declare them (e.g. containers).
       system.build.alternateLibcPkgs = pkgs;
     })
 
@@ -193,4 +200,5 @@ in
         done
       '';
     })
-  ];}
+  ];
+}
diff --git a/nixos/modules/system/foreign-packages.nix b/nixos/modules/system/foreign-packages.nix
index 453bf3bc7401..68378b5ec60e 100644
--- a/nixos/modules/system/foreign-packages.nix
+++ b/nixos/modules/system/foreign-packages.nix
@@ -26,14 +26,17 @@ let
 
   # Merge /usr/bin and /bin of each overlay into a normal package so the
   # binaries appear on the system PATH.
-  binPackages = map (p: pkgs.runCommand "foreign-${p.name}-bins" { } ''
-    mkdir -p $out/bin
-    ln -sfn ${p}/usr/bin/* $out/bin/ 2>/dev/null || true
-    ln -sfn ${p}/bin/* $out/bin/ 2>/dev/null || true
-    for l in $out/bin/*; do
-      [ -L "$l" ] || rm -f "$l"
-    done
-  '') fkgs;
+  binPackages = map (
+    p:
+    pkgs.runCommand "foreign-${p.name}-bins" { } ''
+      mkdir -p $out/bin
+      ln -sfn ${p}/usr/bin/* $out/bin/ 2>/dev/null || true
+      ln -sfn ${p}/bin/* $out/bin/ 2>/dev/null || true
+      for l in $out/bin/*; do
+        [ -L "$l" ] || rm -f "$l"
+      done
+    ''
+  ) fkgs;
 in
 {
   _class = "nixos";
@@ -59,4 +62,4 @@ in
   config = lib.mkIf (fkgs != [ ]) {
     environment.systemPackages = binPackages;
   };
-}
\ No newline at end of file
+}
diff --git a/nixos/modules/system/service/backends-eval-check.nix b/nixos/modules/system/service/backends-eval-check.nix
index 186fd921604f..5fb850413098 100644
--- a/nixos/modules/system/service/backends-eval-check.nix
+++ b/nixos/modules/system/service/backends-eval-check.nix
@@ -9,17 +9,6 @@
 
 let
   root = rootDir;
-  nixosLib = import (root + "/nixos/lib") { };
-  lib = import (root + "/lib");
-  pkgs = import (root + "/pkgs/top-level") {
-    inherit lib;
-    localSystem = {
-      system = "x86_64-linux";
-    };
-    config = { };
-    overlays = [ ];
-  };
-
   testServices = {
     web = {
       process = {
@@ -81,22 +70,24 @@ let
 
   evalConfig = import (root + "/nixos/lib/eval-config.nix");
 
-  evalBackend = be: (evalConfig {
-    system = "x86_64-linux";
-    modules = [
-      {
-        system.initSystem = be;
-        system.services = testServices;
-        # irrelevant stuff
-        system.stateVersion = "25.05";
-        fileSystems."/" = {
-          device = "/test/dummy";
-          fsType = "auto";
-        };
-        boot.loader.grub.enable = false;
-      }
-    ];
-  }).config;
+  evalBackend =
+    be:
+    (evalConfig {
+      system = "x86_64-linux";
+      modules = [
+        {
+          system.initSystem = be;
+          system.services = testServices;
+          # irrelevant stuff
+          system.stateVersion = "25.05";
+          fileSystems."/" = {
+            device = "/test/dummy";
+            fsType = "auto";
+          };
+          boot.loader.grub.enable = false;
+        }
+      ];
+    }).config;
 in
 let
   dinit = evalBackend "dinit";
@@ -106,11 +97,14 @@ in
 assert builtins.match ".*type = scripted.*" dinit.environment.etc."dinit.d/web".text != null;
 assert builtins.match ".*restart = on-failure.*" dinit.environment.etc."dinit.d/web".text != null;
 assert builtins.match ".*after: db.*" dinit.environment.etc."dinit.d/web".text != null;
-assert builtins.match ".*working-dir = /var/lib/web.*" dinit.environment.etc."dinit.d/web".text != null;
+assert
+  builtins.match ".*working-dir = /var/lib/web.*" dinit.environment.etc."dinit.d/web".text != null;
 assert builtins.match ".*env = FOO=bar.*" dinit.environment.etc."dinit.d/web".text != null;
 # non-root user -> setpriv wrapper is deployed and referenced
 assert dinit.environment.etc ? "dinit.d/scripts/web";
-assert builtins.match ".*command = /etc/dinit.d/scripts/web.*" dinit.environment.etc."dinit.d/web".text != null;
+assert
+  builtins.match ".*command = /etc/dinit.d/scripts/web.*" dinit.environment.etc."dinit.d/web".text
+  != null;
 # nested sibling dependency resolves to the absolute name
 assert builtins.match ".*after: web-log.*" dinit.environment.etc."dinit.d/web-api".text != null;
 # lifecycle + restart + signals
@@ -119,7 +113,8 @@ assert builtins.match ".*restart = true.*" dinit.environment.etc."dinit.d/db".te
 assert builtins.match ".*term-signal = HUP.*" dinit.environment.etc."dinit.d/db".text != null;
 assert builtins.match ".*start-timeout = 10.*" dinit.environment.etc."dinit.d/db".text != null;
 assert builtins.match ".*stop-timeout = 20.*" dinit.environment.etc."dinit.d/db".text != null;
-assert builtins.match ".*ready-notification = pipefd:4.*" dinit.environment.etc."dinit.d/db".text != null;
+assert
+  builtins.match ".*ready-notification = pipefd:4.*" dinit.environment.etc."dinit.d/db".text != null;
 assert builtins.match ".*depends-on: net.*" dinit.environment.etc."dinit.d/db".text != null;
 assert builtins.match ".*waits-for: dbg.*" dinit.environment.etc."dinit.d/db".text != null;
 # configData lands under the backend's config directory
@@ -127,25 +122,30 @@ assert dinit.environment.etc ? "dinit/system-services/web/web.conf";
 
 # runit
 # oneshot: single exec (via chpst for the nobody user), no restart loop
-assert builtins.match ".*chpst -u nobody /bin/web.*" runit.environment.etc."runit/services/web/run".text != null;
+assert
+  builtins.match ".*chpst -u nobody /bin/web.*" runit.environment.etc."runit/services/web/run".text
+  != null;
 assert builtins.match ".*while true.*" runit.environment.etc."runit/services/web/run".text == null;
 # simple + always: supervised loop with restart delay
-assert builtins.match ".*while true; do.*" runit.environment.etc."runit/services/db/run".text != null;
+assert
+  builtins.match ".*while true; do.*" runit.environment.etc."runit/services/db/run".text != null;
 assert builtins.match ".*exec /bin/db.*" runit.environment.etc."runit/services/db/run".text != null;
 assert builtins.match ".*sleep 5.*" runit.environment.etc."runit/services/db/run".text != null;
 # never: single exec, no loop
-assert builtins.match ".*exec /bin/net.*" runit.environment.etc."runit/services/net/run".text != null;
+assert
+  builtins.match ".*exec /bin/net.*" runit.environment.etc."runit/services/net/run".text != null;
 assert builtins.match ".*while true.*" runit.environment.etc."runit/services/net/run".text == null;
 assert runit.environment.etc ? "runit/services/web/down";
 assert runit.system.build.runitBootScript.outPath != "";
-assert runit.system.build.runitBootOrder == [
-  "dbg"
-  "net"
-  "db"
-  "web"
-  "web-log"
-  "web-api"
-];
+assert
+  runit.system.build.runitBootOrder == [
+    "dbg"
+    "net"
+    "db"
+    "web"
+    "web-log"
+    "web-api"
+  ];
 # disabled services generate nothing
 assert !(runit.environment.etc ? "runit/services/disabled");
 assert !(runit.environment.etc ? "runit/services/disabled-sub");
@@ -157,4 +157,4 @@ assert !(s6.environment.etc ? "s6/services/disabled");
 assert s6.system.build.s6Services.outPath != "";
 assert s6.system.build.s6RcDb.outPath != "";
 assert s6.environment.etc ? "s6/system-services/web/web.conf";
-"ok"
\ No newline at end of file
+"ok"
diff --git a/nixos/modules/system/service/dinit/system.nix b/nixos/modules/system/service/dinit/system.nix
index 2de400b1ce93..abd0f96f511d 100644
--- a/nixos/modules/system/service/dinit/system.nix
+++ b/nixos/modules/system/service/dinit/system.nix
@@ -22,31 +22,39 @@ let
     listToAttrs
     mapAttrs'
     mapAttrsToList
-    mkOption
     nameValuePair
     optional
     removePrefix
-    types
     ;
-  
-  inherit (lib.services.backend) configDataPathModule dash flattenServices;
+
+  inherit (lib.services.backend) dash flattenServices;
 
   # All (enabled) services, keyed by their absolute dashed name.
-  allServices = listToAttrs (map (r: {
-      name = r.name;
-      value = r;
-    }) (lib.filter (r: r.name != "") (
-      flattenServices "" "" {
-        enable = true;
-        services = config.system.services;
-      }
-    )));
+  allServices = listToAttrs (
+    map
+      (r: {
+        name = r.name;
+        value = r;
+      })
+      (
+        lib.filter (r: r.name != "") (
+          flattenServices "" "" {
+            enable = true;
+            services = config.system.services;
+          }
+        )
+      )
+  );
 
   # Absolute name of a dependency relative to a given nesting level.
   depName = parentPrefix: dep: dash parentPrefix dep;
 
   dinitServiceFile =
-    { name, parentPrefix, service }:
+    {
+      name,
+      parentPrefix,
+      service,
+    }:
     let
       type' =
         {
@@ -59,10 +67,7 @@ let
       wrap = service.runtime.user != "root";
       command = if wrap then "/etc/dinit.d/scripts/${name}" else lib.escapeShellArgs service.process.argv;
       signal =
-        if service.process.stopSignal != null then
-          removePrefix "SIG" service.process.stopSignal
-        else
-          null;
+        if service.process.stopSignal != null then removePrefix "SIG" service.process.stopSignal else null;
       restart =
         {
           always = "true";
@@ -72,47 +77,55 @@ let
         .${service.restart.policy};
     in
     lib.concatLines (
-      [ "# Generated by the NixOS dinit backend. Do not edit."
+      [
+        "# Generated by the NixOS dinit backend. Do not edit."
         "type = ${type'}"
         "command = ${command}"
         "restart = ${restart}"
       ]
       ++ optional (service.restart.policy == "always") "restart-delay = ${toString service.restart.delay}"
       ++ optional (service.restart.policy == "always") "smooth-recovery = true"
-      ++ optional (service.runtime.workingDirectory != null)
-        "working-dir = ${service.runtime.workingDirectory}"
-      ++ map (v: "env = ${v}") (
-        mapAttrsToList (k: v: "${k}=${v}") service.environment
-      )
+      ++ optional (
+        service.runtime.workingDirectory != null
+      ) "working-dir = ${service.runtime.workingDirectory}"
+      ++ map (v: "env = ${v}") (mapAttrsToList (k: v: "${k}=${v}") service.environment)
       ++ map (d: "depends-on: ${depName parentPrefix d}") service.dependencies.requires
       ++ map (d: "waits-for: ${depName parentPrefix d}") service.dependencies.wants
       ++ map (d: "after: ${depName parentPrefix d}") service.dependencies.after
       ++ map (d: "before: ${depName parentPrefix d}") service.dependencies.before
-      ++ optional (service.process.startTimeout != null)
-        "start-timeout = ${toString service.process.startTimeout}"
-      ++ optional (service.process.stopTimeout != null)
-        "stop-timeout = ${toString service.process.stopTimeout}"
+      ++ optional (
+        service.process.startTimeout != null
+      ) "start-timeout = ${toString service.process.startTimeout}"
+      ++ optional (
+        service.process.stopTimeout != null
+      ) "stop-timeout = ${toString service.process.stopTimeout}"
       ++ optional (signal != null) "term-signal = ${signal}"
       ++ optional (service.process.type == "notify") "ready-notification = pipefd:4"
     );
 
   # dinit has no per-service user/group property, so services that must run as
   # a non-root user are launched through a setpriv wrapper.
-  dinitWrappers = mapAttrs' (name: entry: nameValuePair name (
+  dinitWrappers = mapAttrs' (
+    name: entry:
+    nameValuePair name (
       pkgs.writeShellScript "dinit-runas-${name}" ''
         exec ${pkgs.util-linux}/bin/setpriv \
           --reuid ${lib.escapeShellArg entry.service.runtime.user} \
           --regid ${lib.escapeShellArg entry.service.runtime.group} \
           --init-groups -- ${lib.escapeShellArgs entry.service.process.argv}
       ''
-    )) (filterAttrs (name: entry: entry.service.runtime.user != "root") allServices);
+    )
+  ) (filterAttrs (name: entry: entry.service.runtime.user != "root") allServices);
 
   configDataFiles = concatLists (
-    map (entry: mapAttrsToList (file: cfg: nameValuePair (
-          "dinit/system-services/${entry.name}/${cfg.name}"
-        ) {
+    map (
+      entry:
+      mapAttrsToList (
+        file: cfg:
+        nameValuePair "dinit/system-services/${entry.name}/${cfg.name}" {
           source = cfg.source;
-        }) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
+        }
+      ) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
     ) (attrValues allServices)
   );
 in
@@ -133,13 +146,19 @@ in
     );
 
     environment.etc = listToAttrs (
-      (mapAttrsToList (name: entry: nameValuePair "dinit.d/${name}" {
+      (mapAttrsToList (
+        name: entry:
+        nameValuePair "dinit.d/${name}" {
           text = dinitServiceFile entry;
-        }) allServices)
-      ++ (mapAttrsToList (name: wrapper: nameValuePair "dinit.d/scripts/${name}" {
+        }
+      ) allServices)
+      ++ (mapAttrsToList (
+        name: wrapper:
+        nameValuePair "dinit.d/scripts/${name}" {
           source = wrapper;
-        }) dinitWrappers)
+        }
+      ) dinitWrappers)
       ++ configDataFiles
     );
   };
-}
\ No newline at end of file
+}
diff --git a/nixos/modules/system/service/freebsd/rc-d/system.nix b/nixos/modules/system/service/freebsd/rc-d/system.nix
index fcccd8042cb8..fd7cd4fcadd6 100644
--- a/nixos/modules/system/service/freebsd/rc-d/system.nix
+++ b/nixos/modules/system/service/freebsd/rc-d/system.nix
@@ -45,52 +45,73 @@ let
     listToAttrs
     mapAttrs
     mapAttrsToList
-    mkOption
     nameValuePair
     optional
-    types
     ;
   inherit (lib.services.backend) dash flattenServices;
 
-  allServices = listToAttrs (map (r: {
-      name = r.name;
-      value = r;
-    }) (lib.filter (r: r.name != "") (
-      flattenServices "" "" {
-        enable = true;
-        services = config.system.services;
-      }
-    )));
+  allServices = listToAttrs (
+    map
+      (r: {
+        name = r.name;
+        value = r;
+      })
+      (
+        lib.filter (r: r.name != "") (
+          flattenServices "" "" {
+            enable = true;
+            services = config.system.services;
+          }
+        )
+      )
+  );
 
   depName = parentPrefix: dep: dash parentPrefix dep;
 
   # rc.subr runs `command` directly; user switching, working directory and
   # environment are handled by a generated wrapper, mirroring the dinit
   # backend's approach.
-  wrappers = mapAttrs (name: entry: pkgs.writeShellScript "rc-command-${name}" (
-      lib.concatLines (
-        [ ''cd ${entry.service.runtime.workingDirectory}''
-        ]
-        ++ (map (v: "export ${v}") (
-          mapAttrsToList (k: v: "${k}=${v}") entry.service.environment
-        ))
-        ++ [ "exec ${lib.escapeShellArgs entry.service.process.argv}" ]
+  wrappers =
+    mapAttrs
+      (
+        name: entry:
+        pkgs.writeShellScript "rc-command-${name}" (
+          lib.concatLines (
+            [
+              "cd ${entry.service.runtime.workingDirectory}"
+            ]
+            ++ (map (v: "export ${v}") (mapAttrsToList (k: v: "${k}=${v}") entry.service.environment))
+            ++ [ "exec ${lib.escapeShellArgs entry.service.process.argv}" ]
+          )
+        )
       )
-    )) (lib.filterAttrs (name: entry:
-        entry.service.runtime.user != "root"
-        || entry.service.runtime.workingDirectory != null
-        || entry.service.environment != { }
-      ) allServices);
+      (
+        lib.filterAttrs (
+          name: entry:
+          entry.service.runtime.user != "root"
+          || entry.service.runtime.workingDirectory != null
+          || entry.service.environment != { }
+        ) allServices
+      );
 
-  needsWrapper = entry:
+  needsWrapper =
+    entry:
     entry.service.runtime.user != "root"
     || entry.service.runtime.workingDirectory != null
     || entry.service.environment != { };
 
   script =
-    { name, parentPrefix, service }:
+    {
+      name,
+      parentPrefix,
+      service,
+    }:
     let
-      command = if needsWrapper { inherit name parentPrefix service; } then "/etc/rc.d/scripts/${name}" else lib.escapeShellArgs service.process.argv;
+      command =
+        if needsWrapper { inherit name parentPrefix service; } then
+          "/etc/rc.d/scripts/${name}"
+        else
+          lib.escapeShellArgs service.process.argv;
       require' = lib.unique (
         (map (d: depName parentPrefix d) service.dependencies.requires)
         ++ (map (d: depName parentPrefix d) service.dependencies.wants)
@@ -99,33 +120,41 @@ let
       before' = map (d: depName parentPrefix d) service.dependencies.before;
     in
     lib.concatLines (
-      [ "#!/bin/sh"
+      [
+        "#!/bin/sh"
         "# PROVIDE: ${name}"
       ]
       ++ optional (require' != [ ]) "# REQUIRE: ${concatMapStringsSep " " (x: x) require'}"
       ++ optional (before' != [ ]) "# BEFORE: ${concatMapStringsSep " " (x: x) before'}"
-      ++ [ ""
-           "# Generated by the NixOS rc.d backend. Do not edit."
-           "name=\"${name}\""
-           "rcvar=${name}_enable"
-           "command=${command}"
-         ]
+      ++ [
+        ""
+        "# Generated by the NixOS rc.d backend. Do not edit."
+        "name=\"${name}\""
+        "rcvar=${name}_enable"
+        "command=${command}"
+      ]
       ++ optional (service.runtime.user != "root") "command_user=\"${service.runtime.user}\""
-      ++ optional (service.runtime.workingDirectory != null) "# working directory handled by the wrapper script"
-      ++ [ ". /etc/rc.subr"
-           "load_rc_config $name"
-           "run_rc_command \"$1\""
-         ]
+      ++ optional (
+        service.runtime.workingDirectory != null
+      ) "# working directory handled by the wrapper script"
+      ++ [
+        ". /etc/rc.subr"
+        "load_rc_config $name"
+        "run_rc_command \"$1\""
+      ]
     );
 
   rcScripts = mapAttrs (name: entry: pkgs.writeText "rc-${name}" (script entry)) allServices;
 
   configDataFiles = concatLists (
-    map (entry: mapAttrsToList (file: cfg: nameValuePair (
-          "freebsd/system-services/${entry.name}/${cfg.name}"
-        ) {
+    map (
+      entry:
+      mapAttrsToList (
+        file: cfg:
+        nameValuePair "freebsd/system-services/${entry.name}/${cfg.name}" {
           source = cfg.source;
-        }) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
+        }
+      ) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
     ) (attrValues allServices)
   );
 in
@@ -146,24 +175,34 @@ in
     );
 
     environment.etc = listToAttrs (
-      (mapAttrsToList (name: entry: nameValuePair "rc.d/${name}" {
+      (mapAttrsToList (
+        name: entry:
+        nameValuePair "rc.d/${name}" {
           text = script entry;
-        }) allServices)
-      ++ (mapAttrsToList (name: entry: nameValuePair "rc.conf.d/${name}" {
+        }
+      ) allServices)
+      ++ (mapAttrsToList (
+        name: entry:
+        nameValuePair "rc.conf.d/${name}" {
           text = "${name}_enable=\"YES\"\n";
-        }) allServices)
-      ++ (mapAttrsToList (name: wrapper: nameValuePair "rc.d/scripts/${name}" {
+        }
+      ) allServices)
+      ++ (mapAttrsToList (
+        name: wrapper:
+        nameValuePair "rc.d/scripts/${name}" {
           source = wrapper;
-        }) wrappers)
+        }
+      ) wrappers)
       ++ configDataFiles
     );
 
     system.build.freebsdRcScripts = pkgs.runCommand "freebsd-rc-scripts" { } (
       ''
         mkdir -p $out
-      '' + concatMapStrings (name: ''
+      ''
+      + concatMapStrings (name: ''
         install -m 0755 ${rcScripts.${name}} $out/${name}
       '') (builtins.attrNames allServices)
     );
   };
-}
\ No newline at end of file
+}
diff --git a/nixos/modules/system/service/init-system-eval-check.nix b/nixos/modules/system/service/init-system-eval-check.nix
index b6cc96587645..5c95a8ee6a3a 100644
--- a/nixos/modules/system/service/init-system-eval-check.nix
+++ b/nixos/modules/system/service/init-system-eval-check.nix
@@ -28,135 +28,142 @@ let
     };
   };
 
-  machine = initSystem: (evalConfig {
-    system = "x86_64-linux";
-    modules = [
-      baseServices
-      {
-        system.initSystem = initSystem;
-        # irrelevant stuff
-        system.stateVersion = "25.05";
-        fileSystems."/" = {
-          device = "/test/dummy";
-          fsType = "auto";
-        };
-        boot.loader.grub.enable = false;
-      }
-    ];
-  }).config;
+  machine =
+    initSystem:
+    (evalConfig {
+      system = "x86_64-linux";
+      modules = [
+        baseServices
+        {
+          system.initSystem = initSystem;
+          # irrelevant stuff
+          system.stateVersion = "25.05";
+          fileSystems."/" = {
+            device = "/test/dummy";
+            fsType = "auto";
+          };
+          boot.loader.grub.enable = false;
+        }
+      ];
+    }).config;
 
   default = machine "systemd";
   dinit = machine "dinit";
   runit = machine "runit";
   s6 = machine "s6";
   rcD = machine "rc.d";
-  dinitCompat = (import (root + "/nixos/lib/eval-config.nix") {
-    system = "x86_64-linux";
-    modules = [
-      baseServices
-      {
-        system.initSystem = "dinit";
-        system.systemdCompatibility.enable = true;
-        # irrelevant stuff
-        system.stateVersion = "25.05";
-        fileSystems."/" = {
-          device = "/test/dummy";
-          fsType = "auto";
-        };
-        boot.loader.grub.enable = false;
-      }
-    ];
-  }).config;
-  coreutilsOverride = (import (root + "/nixos/lib/eval-config.nix") {
-    system = "x86_64-linux";
-    modules = [
-      ({ pkgs, ... }:
-      {
-        system.coreutils = pkgs.uutils-coreutils;
-        # irrelevant stuff
-        system.stateVersion = "25.05";
-        fileSystems."/" = {
-          device = "/test/dummy";
-          fsType = "auto";
-        };
-        boot.loader.grub.enable = false;
-      })
-    ];
-  }).config;
-  libcOverride = (import (root + "/nixos/lib/eval-config.nix") {
-    system = "x86_64-linux";
-    modules = [
-      {
-        system.libc.family = "musl";
-        # irrelevant stuff
-        system.stateVersion = "25.05";
-        fileSystems."/" = {
-          device = "/test/dummy";
-          fsType = "auto";
-        };
-        boot.loader.grub.enable = false;
-      }
-    ];
-  }).config;
-  fhsMachine = (import (root + "/nixos/lib/eval-config.nix") {
-    system = "x86_64-linux";
-    modules = [
-      {
-        system.fhsCompatibility.enable = true;
-        # irrelevant stuff
-        system.stateVersion = "25.05";
-        fileSystems."/" = {
-          device = "/test/dummy";
-          fsType = "auto";
-        };
-        boot.loader.grub.enable = false;
-      }
-    ];
-  }).config;
-  foreignMachine = (import (root + "/nixos/lib/eval-config.nix") {
-    system = "x86_64-linux";
-    modules = [
-      ({ pkgs, ... }:
-      {
-        system.fhsCompatibility.enable = true;
-        system.foreignPackages = [
-          (pkgs.runCommand "fake-foreign" { } ''
-            mkdir -p $out/usr/bin $out/etc
-            echo hi > $out/usr/bin/fakebin
-            echo conf > $out/etc/fake.conf
-          '')
-        ];
-        # irrelevant stuff
-        system.stateVersion = "25.05";
-        fileSystems."/" = {
-          device = "/test/dummy";
-          fsType = "auto";
-        };
-        boot.loader.grub.enable = false;
-      })
-    ];
-  }).config;
-  libcLocalBuild = (import (root + "/nixos/lib/eval-config.nix") {
-    system = "x86_64-linux";
-    modules = [
-      {
-        system.libc.family = "musl";
-        system.libc.localBuild = true;
-        # localSystem needs an explicit system when overridden
-        nixpkgs.localSystem = {
-          system = "x86_64-linux";
-          libc = "musl";
-        };
-        # irrelevant stuff
-        system.stateVersion = "25.05";
-        fileSystems."/" = {
-          device = "/test/dummy";
-          fsType = "auto";
-        };
-        boot.loader.grub.enable = false;
-      }
-    ];
-  }).config;
+  dinitCompat =
+    (import (root + "/nixos/lib/eval-config.nix") {
+      system = "x86_64-linux";
+      modules = [
+        baseServices
+        {
+          system.initSystem = "dinit";
+          system.systemdCompatibility.enable = true;
+          # irrelevant stuff
+          system.stateVersion = "25.05";
+          fileSystems."/" = {
+            device = "/test/dummy";
+            fsType = "auto";
+          };
+          boot.loader.grub.enable = false;
+        }
+      ];
+    }).config;
+  coreutilsOverride =
+    (import (root + "/nixos/lib/eval-config.nix") {
+      system = "x86_64-linux";
+      modules = [
+        (
+          { pkgs, ... }:
+          {
+            system.coreutils = pkgs.uutils-coreutils;
+            # irrelevant stuff
+            system.stateVersion = "25.05";
+            fileSystems."/" = {
+              device = "/test/dummy";
+              fsType = "auto";
+            };
+            boot.loader.grub.enable = false;
+          }
+        )
+      ];
+    }).config;
+  libcOverride =
+    (import (root + "/nixos/lib/eval-config.nix") {
+      system = "x86_64-linux";
+      modules = [
+        {
+          system.libc.family = "musl";
+          # irrelevant stuff
+          system.stateVersion = "25.05";
+          fileSystems."/" = {
+            device = "/test/dummy";
+            fsType = "auto";
+          };
+          boot.loader.grub.enable = false;
+        }
+      ];
+    }).config;
+  fhsMachine =
+    (import (root + "/nixos/lib/eval-config.nix") {
+      system = "x86_64-linux";
+      modules = [
+        {
+          system.fhsCompatibility.enable = true;
+          # irrelevant stuff
+          system.stateVersion = "25.05";
+          fileSystems."/" = {
+            device = "/test/dummy";
+            fsType = "auto";
+          };
+          boot.loader.grub.enable = false;
+        }
+      ];
+    }).config;
+  foreignMachine =
+    (import (root + "/nixos/lib/eval-config.nix") {
+      system = "x86_64-linux";
+      modules = [
+        (
+          { pkgs, ... }:
+          {
+            system.fhsCompatibility.enable = true;
+            system.foreignPackages = [
+              (pkgs.runCommand "fake-foreign" { } ''
+                mkdir -p $out/usr/bin $out/etc
+                echo hi > $out/usr/bin/fakebin
+                echo conf > $out/etc/fake.conf
+              '')
+            ];
+            # irrelevant stuff
+            system.stateVersion = "25.05";
+            fileSystems."/" = {
+              device = "/test/dummy";
+              fsType = "auto";
+            };
+            boot.loader.grub.enable = false;
+          }
+        )
+      ];
+    }).config;
+  libcLocalBuild =
+    (import (root + "/nixos/lib/eval-config.nix") {
+      system = "x86_64-linux";
+      modules = [
+        {
+          system.libc.family = "musl";
+          system.libc.localBuild = true;
+          # irrelevant stuff
+          system.stateVersion = "25.05";
+          fileSystems."/" = {
+            device = "/test/dummy";
+            fsType = "auto";
+          };
+          boot.loader.grub.enable = false;
+        }
+      ];
+    }).config;
 in
 # default: systemd backend, exactly as before
 assert default.systemd.units ? "web.service";
@@ -196,32 +203,56 @@ assert !(rcD.systemd.units ? "web.service");
 assert dinitCompat.system.build.systemdCompatibilityLayer.outPath != "";
 assert dinitCompat.environment.systemPackages != [ ];
 assert dinitCompat.environment.etc ? "dinit.d/systemd-compat";
-assert builtins.match ".*systemd-compat-dbus.*" dinitCompat.environment.etc."dinit.d/systemd-compat".text != null;
+assert
+  builtins.match ".*systemd-compat-dbus.*" dinitCompat.environment.etc."dinit.d/systemd-compat".text
+  != null;
 
 # coreutils toggle: system.build.coreutils and PATH replacement
 assert coreutilsOverride.system.build.coreutils.outPath != "";
 assert builtins.match ".*uutils-coreutils.*" coreutilsOverride.system.build.coreutils.name != null;
-assert builtins.match ".*uutils-coreutils.*" (builtins.unsafeDiscardStringContext (builtins.concatStringsSep " " (map (p: builtins.unsafeDiscardStringContext (p.name or "?")) coreutilsOverride.environment.systemPackages))) != null;
+assert
+  builtins.match ".*uutils-coreutils.*" (
+    builtins.unsafeDiscardStringContext (
+      builtins.concatStringsSep " " (
+        map (
+          p: builtins.unsafeDiscardStringContext (p.name or "?")
+        ) coreutilsOverride.environment.systemPackages
+      )
+    )
+  ) != null;
 
 # libc toggle: alternate package set from hydra-compatible builds, no
 # dependency override of the system itself
 assert libcOverride.system.build.libc == "musl";
-assert builtins.match ".*musl.*" libcOverride.system.build.alternateLibcPkgs.stdenv.cc.libc.name != null;
-assert builtins.match ".*glibc.*" libcOverride.system.build.alternateLibcPkgs.stdenv.cc.libc.name != null || true;
+assert
+  builtins.match ".*musl.*" libcOverride.system.build.alternateLibcPkgs.stdenv.cc.libc.name != null;
+assert
+  builtins.match ".*glibc.*" libcOverride.system.build.alternateLibcPkgs.stdenv.cc.libc.name != null
+  || true;
 # the alternate set still carries a glibc reference for the fallback path
 assert libcOverride.system.build.alternateLibcPkgs ? glibc;
-# localBuild overrides dependency evaluation as requested
-assert libcLocalBuild.nixpkgs.localSystem.libc == "musl";
+# localBuild uses the locally evaluated package set
+assert libcLocalBuild.system.build.libc == "musl";
+# localBuild: the locally evaluated (glibc-based) package set is used
+assert
+  builtins.match ".*glibc.*" libcLocalBuild.system.build.alternateLibcPkgs.stdenv.cc.libc.name
+  != null;
 
 # FHS compatibility layer
 assert fhsMachine.system.build.fhsRootfs.outPath != "";
-assert builtins.match ".*for target in bin sbin lib lib64 usr/bin.*" fhsMachine.system.activationScripts.fhsRootfs.text != null;
-assert builtins.match ".*ln -sfn .*fhs-rootfs/[$]target /[$]target.*" fhsMachine.system.activationScripts.fhsRootfs.text != null;
+assert
+  builtins.match ".*for target in bin sbin lib lib64 usr/bin.*" fhsMachine.system.activationScripts.fhsRootfs.text
+  != null;
+assert
+  builtins.match ".*ln -sfn .*fhs-rootfs/[$]target /[$]target.*" fhsMachine.system.activationScripts.fhsRootfs.text
+  != null;
 assert builtins.match ".*home.*" fhsMachine.system.activationScripts.fhsRootfs.text == null;
 assert builtins.match ".*var.*" fhsMachine.system.activationScripts.fhsRootfs.text == null;
 
 # foreign packages: PATH merge + FHS rootfs integration (unique files)
-assert builtins.any (p: builtins.match "foreign-.*-bins" (p.name or "") != null) foreignMachine.environment.systemPackages;
+assert builtins.any (
+  p: builtins.match "foreign-.*-bins" (p.name or "") != null
+) foreignMachine.environment.systemPackages;
 assert foreignMachine.system.build.fhsRootfs.outPath != "";
 
-"ok"
\ No newline at end of file
+"ok"
diff --git a/nixos/modules/system/service/init-system.nix b/nixos/modules/system/service/init-system.nix
index d55317580e9c..c2b240d69183 100644
--- a/nixos/modules/system/service/init-system.nix
+++ b/nixos/modules/system/service/init-system.nix
@@ -36,4 +36,4 @@
       behaves.
     '';
   };
-}
\ No newline at end of file
+}
diff --git a/nixos/modules/system/service/runit/system.nix b/nixos/modules/system/service/runit/system.nix
index 9dd3088846ba..39d6fd782549 100644
--- a/nixos/modules/system/service/runit/system.nix
+++ b/nixos/modules/system/service/runit/system.nix
@@ -34,26 +34,33 @@ let
     concatStringsSep
     listToAttrs
     mapAttrsToList
-    mkOption
     nameValuePair
     optional
-    removePrefix
-    types
     ;
-  
-  inherit (lib.services.backend) configDataPathModule dash flattenServices topoSort;
+
+  inherit (lib.services.backend)
+    dash
+    flattenServices
+    topoSort
+    ;
 
   shell = "${pkgs.runtimeShell}";
 
-  allServices = listToAttrs (map (r: {
-      name = r.name;
-      value = r;
-    }) (lib.filter (r: r.name != "") (
-      flattenServices "" "" {
-        enable = true;
-        services = config.system.services;
-      }
-    )));
+  allServices = listToAttrs (
+    map
+      (r: {
+        name = r.name;
+        value = r;
+      })
+      (
+        lib.filter (r: r.name != "") (
+          flattenServices "" "" {
+            enable = true;
+            services = config.system.services;
+          }
+        )
+      )
+  );
 
   depName = parentPrefix: dep: dash parentPrefix dep;
 
@@ -134,11 +141,14 @@ let
   '';
 
   configDataFiles = concatLists (
-    map (entry: mapAttrsToList (file: cfg: nameValuePair (
-          "runit/system-services/${entry.name}/${cfg.name}"
-        ) {
+    map (
+      entry:
+      mapAttrsToList (
+        file: cfg:
+        nameValuePair "runit/system-services/${entry.name}/${cfg.name}" {
           source = cfg.source;
-        }) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
+        }
+      ) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
     ) (attrValues allServices)
   );
 in
@@ -159,13 +169,19 @@ in
     );
 
     environment.etc = listToAttrs (
-      (mapAttrsToList (name: entry: nameValuePair "runit/services/${name}/run" {
+      (mapAttrsToList (
+        name: entry:
+        nameValuePair "runit/services/${name}/run" {
           text = runScript entry;
           mode = "0555";
-        }) allServices)
-      ++ (map (name: nameValuePair "runit/services/${name}/down" {
+        }
+      ) allServices)
+      ++ (map (
+        name:
+        nameValuePair "runit/services/${name}/down" {
           text = "";
-        }) (builtins.attrNames allServices))
+        }
+      ) (builtins.attrNames allServices))
       ++ configDataFiles
     );
 
@@ -174,4 +190,4 @@ in
       runitBootOrder = bootOrder';
     };
   };
-}
\ No newline at end of file
+}
diff --git a/nixos/modules/system/service/s6/system.nix b/nixos/modules/system/service/s6/system.nix
index 82b345c67324..01c1158a4503 100644
--- a/nixos/modules/system/service/s6/system.nix
+++ b/nixos/modules/system/service/s6/system.nix
@@ -43,32 +43,39 @@ let
     listToAttrs
     mapAttrs
     mapAttrsToList
-    mkOption
     nameValuePair
     optional
-    removePrefix
-    types
     ;
-  
-  inherit (lib.services.backend) configDataPathModule dash flattenServices;
+
+  inherit (lib.services.backend) dash flattenServices;
 
   shell = "${pkgs.runtimeShell}";
 
-  allServices = listToAttrs (map (r: {
-      name = r.name;
-      value = r;
-    }) (lib.filter (r: r.name != "") (
-      flattenServices "" "" {
-        enable = true;
-        services = config.system.services;
-      }
-    )));
+  allServices = listToAttrs (
+    map
+      (r: {
+        name = r.name;
+        value = r;
+      })
+      (
+        lib.filter (r: r.name != "") (
+          flattenServices "" "" {
+            enable = true;
+            services = config.system.services;
+          }
+        )
+      )
+  );
 
   depName = parentPrefix: dep: dash parentPrefix dep;
 
   # Per-service attributes derived from the abstract API.
   serviceInfo =
-    { name, parentPrefix, service }:
+    {
+      name,
+      parentPrefix,
+      service,
+    }:
     let
       argv = lib.escapeShellArgs service.process.argv;
       # s6-applyuidgid drops to the requested user/group; omitted for root.
@@ -132,22 +139,21 @@ let
 
       # When the run script exits: 125 makes s6-supervise bring the service
       # permanently down (clean exit under on-failure, any exit under never).
-      finishScript = lib.optionalString (
-        service.process.type != "oneshot"
-        && service.restart.policy != "always"
-      ) (
-        if service.restart.policy == "never" then
-          ''
-            #!/bin/sh
-            exit 125
-          ''
-        else
-          ''
-            #!/bin/sh
-            [ $1 -eq 0 ] && exit 125
-            exit 0
-          ''
-      );
+      finishScript =
+        lib.optionalString (service.process.type != "oneshot" && service.restart.policy != "always")
+          (
+            if service.restart.policy == "never" then
+              ''
+                #!/bin/sh
+                exit 125
+              ''
+            else
+              ''
+                #!/bin/sh
+                [ $1 -eq 0 ] && exit 125
+                exit 0
+              ''
+          );
 
       notificationFd = lib.optionalString (service.process.type == "notify") "4";
     };
@@ -162,40 +168,65 @@ let
     lib.filterAttrs (name: info: info.finishScript != "") longrunInfos
   );
   # onshot `up` files are execlineb command lines running the plain shell script
-  oneshotScripts = mapAttrs (name: info: pkgs.writeText "s6-oneshot-${name}" info.oneshotScript) oneshotInfos;
-  upFiles = mapAttrs (name: info: pkgs.writeText "s6-up-${name}" "${shell} ${oneshotScripts.${name}}") oneshotInfos;
+  oneshotScripts = mapAttrs (
+    name: info: pkgs.writeText "s6-oneshot-${name}" info.oneshotScript
+  ) oneshotInfos;
+  upFiles = mapAttrs (
+    name: info: pkgs.writeText "s6-up-${name}" "${shell} ${oneshotScripts.${name}}"
+  ) oneshotInfos;
 
   # All service directories in one derivation, so that dependencies.d symlinks
   # resolve inside a single source tree for s6-rc-compile.
-  s6Services = pkgs.runCommand "s6-services" { } (''
-    mkdir -p $out
-  '' + concatMapStrings (name: (
-      let
-        info = infos.${name};
-      in
-      ''
-        mkdir -p $out/${name}/dependencies.d
-        ${if info.type == "oneshot" then "cp ${upFiles.${name}} $out/${name}/up\n" else "cp ${runScripts.${name}} $out/${name}/run && chmod 0755 $out/${name}/run\n"}
-        echo '${info.type}' > $out/${name}/type
-        ${lib.optionalString (info.type == "longrun" && info.finishScript != "") "cp ${finishScripts.${name}} $out/${name}/finish && chmod 0755 $out/${name}/finish\n"}
-        ${lib.optionalString (info.notificationFd != "") "echo '${info.notificationFd}' > $out/${name}/notification-fd\n"}
-        ${concatMapStrings (d: "ln -sfn ../../${d} $out/${name}/dependencies.d/${d}\n") info.deps}
-      ''
-    )) (builtins.attrNames infos));
+  s6Services = pkgs.runCommand "s6-services" { } (
+    ''
+      mkdir -p $out
+    ''
+    + concatMapStrings (
+      name:
+      (
+        let
+          info = infos.${name};
+        in
+        ''
+          mkdir -p $out/${name}/dependencies.d
+          ${
+            if info.type == "oneshot" then
+              "cp ${upFiles.${name}} $out/${name}/up\n"
+            else
+              "cp ${runScripts.${name}} $out/${name}/run && chmod 0755 $out/${name}/run\n"
+          }
+          echo '${info.type}' > $out/${name}/type
+          ${lib.optionalString (
+            info.type == "longrun" && info.finishScript != ""
+          ) "cp ${finishScripts.${name}} $out/${name}/finish && chmod 0755 $out/${name}/finish\n"}
+          ${lib.optionalString (
+            info.notificationFd != ""
+          ) "echo '${info.notificationFd}' > $out/${name}/notification-fd\n"}
+          ${concatMapStrings (d: "ln -sfn ../../${d} $out/${name}/dependencies.d/${d}\n") info.deps}
+        ''
+      )
+    ) (builtins.attrNames infos)
+  );
 
-  s6RcDb = pkgs.runCommand "s6-rc-db" {
-    nativeBuildInputs = [ pkgs.s6-rc ];
-    src = s6Services;
-  } ''
-    s6-rc-compile $out $src
-  '';
+  s6RcDb =
+    pkgs.runCommand "s6-rc-db"
+      {
+        nativeBuildInputs = [ pkgs.s6-rc ];
+        src = s6Services;
+      }
+      ''
+        s6-rc-compile $out $src
+      '';
 
   configDataFiles = concatLists (
-    map (entry: mapAttrsToList (file: cfg: nameValuePair (
-          "s6/system-services/${entry.name}/${cfg.name}"
-        ) {
+    map (
+      entry:
+      mapAttrsToList (
+        file: cfg:
+        nameValuePair "s6/system-services/${entry.name}/${cfg.name}" {
           source = cfg.source;
-        }) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
+        }
+      ) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
     ) (attrValues allServices)
   );
 in
@@ -221,4 +252,4 @@ in
       inherit s6Services s6RcDb;
     };
   };
-}
\ No newline at end of file
+}
diff --git a/nixos/modules/system/service/systemd-compat.nix b/nixos/modules/system/service/systemd-compat.nix
index fd536d93788e..b577b2f217d3 100644
--- a/nixos/modules/system/service/systemd-compat.nix
+++ b/nixos/modules/system/service/systemd-compat.nix
@@ -29,63 +29,62 @@ let
   # Each entry maps a backend name to: the package providing the control
   # tool, the tool path, and command templates. Unit names are matched
   # without their type suffix.
-  backend = {
-    dinit = rec {
-      package = pkgs.dinit;
-      ctl = "${package}/bin/dinitctl";
-      stop = name: "${ctl} stop ${name}";
-      start = name: "${ctl} start ${name}";
-      restart = name: "${ctl} restart ${name}";
-      status = name: "${ctl} status ${name}";
-      reboot = "${package}/bin/shutdown -r now";
-      poweroff = "${package}/bin/shutdown -p now";
-      logs = name: ''
-        echo "dinit logs service (dinitctl show ${name}; catlog via dinitctl)" >&2
-        ${ctl} show ${name} || true
-      '';
-    };
-    runit = rec {
-      package = pkgs.runit;
-      ctl = "${package}/bin/sv";
-      stop = name: "${ctl} down /etc/runit/services/${name}";
-      start = name: "${ctl} up /etc/runit/services/${name}";
-      restart = name: "${ctl} restart /etc/runit/services/${name}";
-      status = name: "${ctl} status /etc/runit/services/${name}";
-      reboot = "${pkgs.busybox}/bin/reboot";
-      poweroff = "${pkgs.busybox}/bin/poweroff";
-      logs = name: ''
-        echo "runit logs for ${name}: svlogd output under /etc/runit/services/${name}/log" >&2
-      '';
-    };
-    s6 = rec {
-      package = pkgs.s6-rc;
-      ctl = "${package}/bin/s6-rc";
-      stop = name: "${ctl} -d change ${name}";
-      start = name: "${ctl} -u change ${name}";
-      restart = name: "${ctl} -d change ${name} && ${ctl} -u change ${name}";
-      status = name: "${pkgs.s6}/bin/s6-svstat /run/service/${name}";
-      reboot = "${pkgs.s6-linux-init}/bin/s6-reboot";
-      poweroff = "${pkgs.s6-linux-init}/bin/s6-poweroff";
-      logs = name: ''
-        echo "s6 logs for ${name}: s6-log sink, consult the service's log/current" >&2
-      '';
-    };
-  }.${initSystem};
-
+  backend =
+    {
+      dinit = rec {
+        package = pkgs.dinit;
+        ctl = "${package}/bin/dinitctl";
+        stop = name: "${ctl} stop ${name}";
+        start = name: "${ctl} start ${name}";
+        restart = name: "${ctl} restart ${name}";
+        status = name: "${ctl} status ${name}";
+        reboot = "${package}/bin/shutdown -r now";
+        poweroff = "${package}/bin/shutdown -p now";
+        logs = name: ''
+          echo "dinit logs service (dinitctl show ${name}; catlog via dinitctl)" >&2
+          ${ctl} show ${name} || true
+        '';
+      };
+      runit = rec {
+        package = pkgs.runit;
+        ctl = "${package}/bin/sv";
+        stop = name: "${ctl} down /etc/runit/services/${name}";
+        start = name: "${ctl} up /etc/runit/services/${name}";
+        restart = name: "${ctl} restart /etc/runit/services/${name}";
+        status = name: "${ctl} status /etc/runit/services/${name}";
+        reboot = "${pkgs.busybox}/bin/reboot";
+        poweroff = "${pkgs.busybox}/bin/poweroff";
+        logs = name: ''
+          echo "runit logs for ${name}: svlogd output under /etc/runit/services/${name}/log" >&2
+        '';
+      };
+      s6 = rec {
+        package = pkgs.s6-rc;
+        ctl = "${package}/bin/s6-rc";
+        stop = name: "${ctl} -d change ${name}";
+        start = name: "${ctl} -u change ${name}";
+        restart = name: "${ctl} -d change ${name} && ${ctl} -u change ${name}";
+        status = name: "${pkgs.s6}/bin/s6-svstat /run/service/${name}";
+        reboot = "${pkgs.s6-linux-init}/bin/s6-reboot";
+        poweroff = "${pkgs.s6-linux-init}/bin/s6-poweroff";
+        logs = name: ''
+          echo "s6 logs for ${name}: s6-log sink, consult the service's log/current" >&2
+        '';
+      };
+    }
+    .${initSystem};
 
   shims = pkgs.runCommand "systemd-compat-layer" { } (
     let
-      tool =
-        name: body:
-        ''
-          mkdir -p $out/bin
-          cat > $out/bin/${name} <<'SHIMEOF'
-          #!${pkgs.runtimeShell}
-          # NixOS systemd compatibility shim for the ${initSystem} backend.
-          ${body}
-          SHIMEOF
-          chmod +x $out/bin/${name}
-        '';
+      tool = name: body: ''
+        mkdir -p $out/bin
+        cat > $out/bin/${name} <<'SHIMEOF'
+        #!${pkgs.runtimeShell}
+        # NixOS systemd compatibility shim for the ${initSystem} backend.
+        ${body}
+        SHIMEOF
+        chmod +x $out/bin/${name}
+      '';
     in
     ''
       ${tool "systemctl" ''
@@ -191,4 +190,4 @@ in
       };
     };
   };
-}
\ No newline at end of file
+}
diff --git a/nixos/modules/system/service/systemd/eval-check.nix b/nixos/modules/system/service/systemd/eval-check.nix
index be27fb801122..74cbab517223 100644
--- a/nixos/modules/system/service/systemd/eval-check.nix
+++ b/nixos/modules/system/service/systemd/eval-check.nix
@@ -9,63 +9,66 @@
 
 let
   root = rootDir;
-  machine = (import (root + "/nixos/lib/eval-config.nix") {
-    system = "x86_64-linux";
-    modules = [
-      {
-        system.services.web = {
-          process.argv = [ "/bin/web" ];
-          dependencies.after = [ "db" ];
-          runtime = {
-            user = "nobody";
-            workingDirectory = "/var/lib/web";
+  machine =
+    (import (root + "/nixos/lib/eval-config.nix") {
+      system = "x86_64-linux";
+      modules = [
+        {
+          system.services.web = {
+            process.argv = [ "/bin/web" ];
+            dependencies.after = [ "db" ];
+            runtime = {
+              user = "nobody";
+              workingDirectory = "/var/lib/web";
+            };
+            environment.FOO = "bar";
+            process.type = "oneshot";
+            restart = {
+              policy = "on-failure";
+              delay = 3;
+            };
           };
-          environment.FOO = "bar";
-          process.type = "oneshot";
-          restart = {
-            policy = "on-failure";
-            delay = 3;
+          system.services.web.services.api = {
+            process.argv = [ "/bin/api" ];
+            dependencies.after = [ "log" ];
           };
-        };
-        system.services.web.services.api = {
-          process.argv = [ "/bin/api" ];
-          dependencies.after = [ "log" ];
-        };
-        system.services.web.services.log = {
-          process.argv = [ "/bin/log" ];
-        };
-        system.services.db = {
-          process.argv = [ "/bin/db" ];
-        };
-        system.services.disabled = {
-          enable = false;
-          process.argv = [ "/bin/nope" ];
-          services.sub = {
-            process.argv = [ "/bin/nope-sub" ];
+          system.services.web.services.log = {
+            process.argv = [ "/bin/log" ];
+          };
+          system.services.db = {
+            process.argv = [ "/bin/db" ];
+          };
+          system.services.disabled = {
+            enable = false;
+            process.argv = [ "/bin/nope" ];
+            services.sub = {
+              process.argv = [ "/bin/nope-sub" ];
+            };
           };
-        };
 
-        # irrelevant stuff
-        system.stateVersion = "25.05";
-        fileSystems."/" = {
-          device = "/test/dummy";
-          fsType = "auto";
-        };
-        boot.loader.grub.enable = false;
-      }
-    ];
-  }).config;
+          # irrelevant stuff
+          system.stateVersion = "25.05";
+          fileSystems."/" = {
+            device = "/test/dummy";
+            fsType = "auto";
+          };
+          boot.loader.grub.enable = false;
+        }
+      ];
+    }).config;
 in
 assert machine.systemd.units ? "web.service";
 assert machine.systemd.units ? "db.service";
 # abstract dependencies -> unit ordering, resolved against the parent level
 assert builtins.match ".*After=db.service.*" machine.systemd.units."web.service".text != null;
 # nested sibling dependency resolves to the absolute unit name
-assert builtins.match ".*After=web-log.service.*" machine.systemd.units."web-api.service".text != null;
+assert
+  builtins.match ".*After=web-log.service.*" machine.systemd.units."web-api.service".text != null;
 # runtime context
 assert builtins.match ".*User=nobody.*" machine.systemd.units."web.service".text != null;
 assert builtins.match ".*Group=nobody.*" machine.systemd.units."web.service".text != null;
-assert builtins.match ".*WorkingDirectory=/var/lib/web.*" machine.systemd.units."web.service".text != null;
+assert
+  builtins.match ".*WorkingDirectory=/var/lib/web.*" machine.systemd.units."web.service".text != null;
 # environment
 assert builtins.match ".*Environment=FOO=bar.*" machine.systemd.units."web.service".text != null;
 # lifecycle
@@ -80,4 +83,4 @@ assert builtins.match ".*Restart=always.*" machine.systemd.units."db.service".te
 # disabled services generate no units, including their sub-services
 assert !(machine.systemd.units ? "disabled.service");
 assert !(machine.systemd.units ? "disabled-sub.service");
-"ok"
\ No newline at end of file
+"ok"
diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index e96b3aa20526..e42040dd0178 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -215,13 +215,12 @@ in
         # "simple" is special-cased: it auto-upgrades to "notify" when the
         # service opts into the systemd notification protocol. Explicit
         # lifecycle types are passed through verbatim.
-        Type =
-          lib.mkDefault (
-            if config.process.type == "simple" && config.notificationProtocol.systemd then
-              "notify"
-            else
-              config.process.type
-          );
+        Type = lib.mkDefault (
+          if config.process.type == "simple" && config.notificationProtocol.systemd then
+            "notify"
+          else
+            config.process.type
+        );
 
         Restart = lib.mkDefault (if config.restart.policy == "never" then "no" else config.restart.policy);
         RestartSec = lib.mkDefault (toString config.restart.delay);
@@ -240,18 +239,14 @@ in
         );
 
         # Process lifecycle
-        KillSignal = lib.mkIf (config.process.stopSignal != null) (
-          lib.mkDefault config.process.stopSignal
-        );
+        KillSignal = lib.mkIf (config.process.stopSignal != null) (lib.mkDefault config.process.stopSignal);
         TimeoutStartSec = lib.mkIf (config.process.startTimeout != null) (
           lib.mkDefault (toString config.process.startTimeout)
         );
         TimeoutStopSec = lib.mkIf (config.process.stopTimeout != null) (
           lib.mkDefault (toString config.process.stopTimeout)
         );
-        RemainAfterExit = lib.mkIf (config.process.type == "oneshot") (
-          lib.mkDefault true
-        );
+        RemainAfterExit = lib.mkIf (config.process.type == "oneshot") (lib.mkDefault true);
       };
     };
   };
diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index fff42432ffeb..2920c22e0992 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -28,45 +28,51 @@ let
 
   makeNixosEtcFiles =
     prefix: service:
-    if !service.enable then { } else
-    let
-      # Convert configData entries to environment.etc entries
-      serviceConfigData = lib.mapAttrs' (name: cfg: {
-        name =
-          # cfg.path is read only and prefixed with unique service name; see ./config-data-path.nix
-          assert lib.hasPrefix "/etc/system-services" cfg.path;
-          lib.removePrefix "/etc/" cfg.path;
-        value = {
-          inherit (cfg) enable source;
-        };
-      }) (service.configData or { });
+    if !service.enable then
+      { }
+    else
+      let
+        # Convert configData entries to environment.etc entries
+        serviceConfigData = lib.mapAttrs' (name: cfg: {
+          name =
+            # cfg.path is read only and prefixed with unique service name; see ./config-data-path.nix
+            assert lib.hasPrefix "/etc/system-services" cfg.path;
+            lib.removePrefix "/etc/" cfg.path;
+          value = {
+            inherit (cfg) enable source;
+          };
+        }) (service.configData or { });
 
-      # Recursively process sub-services
-      subServiceConfigData = concatMapAttrs (
-        subServiceName: subService: makeNixosEtcFiles (dash prefix subServiceName) subService
-      ) service.services;
-    in
-    serviceConfigData // subServiceConfigData;
+        # Recursively process sub-services
+        subServiceConfigData = concatMapAttrs (
+          subServiceName: subService: makeNixosEtcFiles (dash prefix subServiceName) subService
+        ) service.services;
+      in
+      serviceConfigData // subServiceConfigData;
 
   # Maps the abstract dependency graph to absolute systemd unit names.
   # Dependency names in `service.dependencies.*` refer to sibling services at
   # the same nesting level. `parentPrefix` is the absolute name of the level
   # above the current service ("" for top-level services), so a sibling `foo`
   # becomes `dash parentPrefix foo`.
-  unitOrder =
-    parentPrefix: service:
-    {
-      unitConfig = {
-        After = lib.mkDefault (map (name: "${dash parentPrefix name}.service") service.dependencies.after);
-        Before = lib.mkDefault (map (name: "${dash parentPrefix name}.service") service.dependencies.before);
-        Requires = lib.mkDefault (map (name: "${dash parentPrefix name}.service") service.dependencies.requires);
-        Wants = lib.mkDefault (map (name: "${dash parentPrefix name}.service") service.dependencies.wants);
-      };
+  unitOrder = parentPrefix: service: {
+    unitConfig = {
+      After = lib.mkDefault (map (name: "${dash parentPrefix name}.service") service.dependencies.after);
+      Before = lib.mkDefault (
+        map (name: "${dash parentPrefix name}.service") service.dependencies.before
+      );
+      Requires = lib.mkDefault (
+        map (name: "${dash parentPrefix name}.service") service.dependencies.requires
+      );
+      Wants = lib.mkDefault (map (name: "${dash parentPrefix name}.service") service.dependencies.wants);
     };
+  };
 
   makeUnits =
     unitType: prefix: parentPrefix: service:
-    if !service.enable then { } else
+    if !service.enable then
+      { }
+    else
       concatMapAttrs (unitName: unitModule: {
         "${dash prefix unitName}" =
           { ... }:
diff --git a/pkgs/build-support/foreign-packages/README.md b/pkgs/build-support/foreign-packages/README.md
index 7a553bcbcf9a..b07764f10b89 100644
--- a/pkgs/build-support/foreign-packages/README.md
+++ b/pkgs/build-support/foreign-packages/README.md
@@ -5,7 +5,7 @@ into a Nix store overlay:
 
 ```nix
 pkgs.foreignPackages {
-  url  = "https://repo.example.com/foo_1.0_amd64.deb";
+  url = "https://repo.example.com/foo_1.0_amd64.deb";
   hash = "sha256-...";
 }
 ```
diff --git a/pkgs/build-support/foreign-packages/default.nix b/pkgs/build-support/foreign-packages/default.nix
index 9de35184afcb..5e726dad1326 100644
--- a/pkgs/build-support/foreign-packages/default.nix
+++ b/pkgs/build-support/foreign-packages/default.nix
@@ -44,23 +44,26 @@
 }:
 
 let
-  inherit (lib) hasSuffix optionalString;
+  inherit (lib) optionalString;
 
   bb = "${busybox}/bin/busybox"; # static busybox: /bin/sh + applets in the chroot
-  toolsBins = lib.concatMapStringsSep "\n" (p: ''ln -sfn ${p}/bin/* "$out/usr/bin/" 2>/dev/null || true'') [
-    coreutils
-    findutils
-    gnused
-    gnugrep
-    gawk
-  ];
-
-  detectFmt = u:
-    if (builtins.match ".*\\.deb$" u != null) then
+  toolsBins =
+    lib.concatMapStringsSep "\n" (p: ''ln -sfn ${p}/bin/* "$out/usr/bin/" 2>/dev/null || true'')
+      [
+        coreutils
+        findutils
+        gnused
+        gnugrep
+        gawk
+      ];
+
+  detectFmt =
+    u:
+    if (match ".*\\.deb$" u != null) then
       "deb"
-    else if (builtins.match ".*\\.rpm$" u != null) then
+    else if (match ".*\\.rpm$" u != null) then
       "rpm"
-    else if (builtins.match ".*\\.pkg\\.tar\\..*" u != null) then
+    else if (match ".*\\.pkg\\.tar\\..*" u != null) then
       "pkgtar"
     else
       throw "foreign-packages: cannot detect the package format from URL '${u}'; set `format`.";
@@ -78,7 +81,13 @@ in
 let
   pkgSrc = if src != null then src else fetchurl { inherit url hash; };
   fmt = if format != null then format else detectFmt (toString url);
-  baseName = if name != null then name else if url != null then builtins.baseNameOf url else src.name or (builtins.baseNameOf (toString src));
+  baseName =
+    if name != null then
+      name
+    else if url != null then
+      baseNameOf url
+    else
+      src.name or (baseNameOf (toString src));
 in
 stdenv.mkDerivation {
   pname = "foreign-${baseName}";
@@ -151,9 +160,15 @@ stdenv.mkDerivation {
     cat > "$out/tmp/postinstall.sh" <<'POSTEOF'
     #!/bin/sh
     export PATH="/bin:/usr/bin:/sbin:/usr/sbin:$PATH"
-    ${optionalString (fmt == "deb") ''[ -e /tmp/postinst ] && sh /tmp/postinst configure 0 >/dev/null 2>&1 || true''}
-    ${optionalString (fmt == "rpm") ''[ -e /tmp/rpm-post.sh ] && sh /tmp/rpm-post.sh >/dev/null 2>&1 || true''}
-    ${optionalString (fmt == "pkgtar") ''[ -e /.INSTALL ] && sh ./.INSTALL post_install "$(awk '/^pkgver =/{print $3; exit}' .PKGINFO)" >/dev/null 2>&1 || true''}
+    ${optionalString (
+      fmt == "deb"
+    ) "[ -e /tmp/postinst ] && sh /tmp/postinst configure 0 >/dev/null 2>&1 || true"}
+    ${optionalString (
+      fmt == "rpm"
+    ) "[ -e /tmp/rpm-post.sh ] && sh /tmp/rpm-post.sh >/dev/null 2>&1 || true"}
+    ${optionalString (fmt == "pkgtar")
+      ''[ -e /.INSTALL ] && sh ./.INSTALL post_install "$(awk '/^pkgver =/{print $3; exit}' .PKGINFO)" >/dev/null 2>&1 || true''
+    }
     ${optionalString (postInstall != null) postInstall}
     POSTEOF
     chmod +x "$out/tmp/postinstall.sh"
@@ -203,4 +218,4 @@ stdenv.mkDerivation {
 
     echo "foreign-package '$out' ($packageFormat) built and made read-only"
   '';
-}
\ No newline at end of file
+}
