From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modular-services: add portable `process.environment` using `UnsetEnvironment`
Date: Sat, 25 Jul 2026 07:38:45 +0000
Message-ID: <545521.patch.0f70ba3fdaba@nixpkgs.nixlore.dev>
In-Reply-To: <545521@nixpkgs.nixlore.dev>
References: <545521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545521/commits/0f70ba3fdaba8b8e6ac008443d27c872b73f5177
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds modular service option `process.environment` to pass an attrset of
env vars to the service manager.
`null` values actively unset the variable before the process starts.

The systemd backend unsets entries using `UnsetEnvironment`,
so the variable is absent even when `Environment=` or
the inherited environment would otherwise supply it.

Differs from the ealier approach from NixOS/nixpkgs#518860, which instead
unset environment variables using `pkgs.execline`, removing its `pkgs` closure
that broke usage for downstream consumers depending on the prior interface.

Assisted-by: Claude:claude-opus-4-8

Signed-off-by: cinereal <cinereal@riseup.net>
---
 doc/build-helpers/testers.chapter.md          |  2 +-
 lib/services/service.nix                      | 20 ++++++
 lib/services/test.nix                         | 53 +++++++++++++++-
 .../system/service/systemd/service.nix        |  8 +++
 nixos/modules/system/service/systemd/test.nix | 53 ++++++++++++++++
 .../testers/modular-service-compliance.nix    | 63 +++++++++++++++++++
 6 files changed, 196 insertions(+), 3 deletions(-)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 241acb439ea6..4c1e7cb47e01 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -741,7 +741,7 @@ Notable attributes:
 
 Compliance suite for [modular service](https://nixos.org/manual/nixos/unstable/#modular-services) integrations.
 
-Tests that a service manager integration correctly handles the portable modular services contract: `process.argv`, sub-services, assertions, and warnings.
+Tests that a service manager integration correctly handles the portable modular services contract: `process.argv`, `process.environment` (including `null` values that unset a variable), sub-services, assertions, and warnings.
 
 ### Return value {#tester-modularServiceCompliance-return}
 
diff --git a/lib/services/service.nix b/lib/services/service.nix
index 5911202547fe..752d4cc9bc4d 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -70,6 +70,26 @@ in
           Command used for reloading in the underlying service manager to reload.
         '';
       };
+
+      environment = lib.mkOption {
+        type = types.lazyAttrsOf (
+          types.nullOr (types.coercedTo (types.either types.path types.package) (x: "${x}") types.str)
+        );
+        default = { };
+        example = lib.literalExpression ''{ FOO = "bar"; PATH = null; }'';
+        description = ''
+          Environment variables passed verbatim to the service process by the
+          service manager. Entries set to `null` actively unset the variable
+          before the process starts, using the backend's native unset mechanism
+          (for the systemd backend, `UnsetEnvironment=`), so the variable is
+          absent even when the service manager or a backend-specific override
+          would otherwise supply it.
+
+          Values appear in the rendered unit and may be world-readable. For
+          secrets, use a backend-specific mechanism such as
+          `systemd.service.serviceConfig.EnvironmentFile`.
+        '';
+      };
     };
 
     notificationProtocol = mkOption {
diff --git a/lib/services/test.nix b/lib/services/test.nix
index 65d05ceb39e9..241711ad45ae 100644
--- a/lib/services/test.nix
+++ b/lib/services/test.nix
@@ -48,6 +48,10 @@ let
             (dummyPkg "cowsay.sh")
             "world"
           ];
+          environment = {
+            FOO = "bar";
+            DROPPED = null;
+          };
         };
       };
       service3 = {
@@ -110,9 +114,16 @@ let
                 "/usr/bin/echo"
                 "hello"
               ];
+              environment = { };
+              reloadCommand = null;
+              reloadSignal = null;
             };
             services = { };
             assertions = [
+              {
+                assertion = true;
+                message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+              }
               {
                 assertion = false;
                 message = "you can't enable this for that reason";
@@ -128,14 +139,28 @@ let
                 "${dummyPkg "cowsay.sh"}"
                 "world"
               ];
+              environment = {
+                FOO = "bar";
+                DROPPED = null;
+              };
+              reloadCommand = null;
+              reloadSignal = null;
             };
             services = { };
-            assertions = [ ];
+            assertions = [
+              {
+                assertion = true;
+                message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+              }
+            ];
             warnings = [ ];
           };
           service3 = {
             process = {
               argv = [ "/bin/false" ];
+              environment = { };
+              reloadCommand = null;
+              reloadSignal = null;
             };
             services.exclacow = {
               process = {
@@ -143,9 +168,16 @@ let
                   "${dummyPkg "cowsay-ng"}/bin/cowsay"
                   "!"
                 ];
+                environment = { };
+                reloadCommand = null;
+                reloadSignal = null;
               };
               services = { };
               assertions = [
+                {
+                  assertion = true;
+                  message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+                }
                 {
                   assertion = false;
                   message = "you can't enable this for such reason";
@@ -153,7 +185,12 @@ let
               ];
               warnings = [ "The `bar' service is deprecated and will go away soon!" ];
             };
-            assertions = [ ];
+            assertions = [
+              {
+                assertion = true;
+                message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+              }
+            ];
             warnings = [ ];
           };
         };
@@ -166,6 +203,10 @@ let
 
     assert
       portable-lib.getAssertions [ "service1" ] exampleEval.config.services.service1 == [
+        {
+          message = "in service1: reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+          assertion = true;
+        }
         {
           message = "in service1: you can't enable this for that reason";
           assertion = false;
@@ -178,6 +219,14 @@ let
       ];
     assert
       portable-lib.getAssertions [ "service3" ] exampleEval.config.services.service3 == [
+        {
+          message = "in service3: reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+          assertion = true;
+        }
+        {
+          message = "in service3.services.exclacow: reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+          assertion = true;
+        }
         {
           message = "in service3.services.exclacow: you can't enable this for such reason";
           assertion = false;
diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index 76814d419931..a8414a6f5e50 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -209,7 +209,15 @@ in
     systemd.services."" = {
       # TODO description;
       wantedBy = lib.mkDefault [ "multi-user.target" ];
+      environment = lib.mapAttrs (_: lib.mkDefault) (
+        lib.filterAttrs (_: v: v != null) config.process.environment
+      );
       serviceConfig = {
+        UnsetEnvironment =
+          let
+            nullEnvKeys = lib.attrNames (lib.filterAttrs (_: v: v == null) config.process.environment);
+          in
+          lib.mkIf (nullEnvKeys != [ ]) (lib.concatStringsSep " " nullEnvKeys);
         ExecReload = lib.mkIf (config.systemd.mainExecReload != null) config.systemd.mainExecReload;
         Type = lib.mkDefault (if config.notificationProtocol.systemd then "notify" else "simple");
         Restart = lib.mkDefault "always";
diff --git a/nixos/modules/system/service/systemd/test.nix b/nixos/modules/system/service/systemd/test.nix
index abd192716b09..e2b491bf6409 100644
--- a/nixos/modules/system/service/systemd/test.nix
+++ b/nixos/modules/system/service/systemd/test.nix
@@ -76,6 +76,41 @@ let
         };
       };
 
+      # Test that `process.environment` becomes `Environment=` entries on the unit,
+      # that null values are dropped from `Environment=` and listed in
+      # `UnsetEnvironment=`.
+      system.services.envvars = {
+        process = {
+          argv = [ hello' ];
+          environment = {
+            FOO = "bar";
+            BAZ = "qux";
+            DROPPED = null;
+          };
+        };
+      };
+
+      # Test that an explicit `systemd.service.environment` override wins over
+      # the portable default produced by `process.environment`.
+      system.services.envvars-override = {
+        process = {
+          argv = [ hello' ];
+          environment.FOO = "from-process";
+        };
+        systemd.service.environment.FOO = "from-systemd";
+      };
+
+      # Test that `process.environment` `null` unsets via `UnsetEnvironment=` even
+      # when the systemd layer sets the same key (true unset, not just "skip
+      # setting").
+      system.services.envvars-unset = {
+        process = {
+          argv = [ hello' ];
+          environment.FOO = null;
+        };
+        systemd.service.environment.FOO = "leaked";
+      };
+
       # Test extending process.argv with systemd specifiers
       system.services.argv-extended =
         { config, ... }:
@@ -137,6 +172,24 @@ runCommand "test-modular-service-systemd-units"
       # The base command should be escaped ($1 -> $$1, m%n -> m%%n), but the appended --systemd-unit %n should not be
       grep -F 'ExecStart="${hello}/bin/hello" "--greeting" "Fun $$1 fact, remainder is often expressed as m%%n" --systemd-unit %n' ${toplevel}/etc/systemd/system/argv-extended.service >/dev/null
 
+      # process.environment becomes Environment= entries; null values are dropped
+      # from Environment= and listed in UnsetEnvironment=.
+      grep -F 'Environment="FOO=bar"' ${toplevel}/etc/systemd/system/envvars.service >/dev/null
+      grep -F 'Environment="BAZ=qux"' ${toplevel}/etc/systemd/system/envvars.service >/dev/null
+      ! grep -F 'Environment=.*DROPPED' ${toplevel}/etc/systemd/system/envvars.service
+      grep -F 'UnsetEnvironment=DROPPED' ${toplevel}/etc/systemd/system/envvars.service >/dev/null
+
+      # systemd.service.environment override wins over process.environment.
+      grep -F 'Environment="FOO=from-systemd"' ${toplevel}/etc/systemd/system/envvars-override.service >/dev/null
+      ! grep -F 'FOO=from-process' ${toplevel}/etc/systemd/system/envvars-override.service
+
+      # process.environment null uses UnsetEnvironment= for true unset, even when
+      # the systemd layer has an Environment= entry for the same key. The
+      # Environment= entry is still emitted; UnsetEnvironment= removes it as the
+      # final step at runtime.
+      grep -F 'Environment="FOO=leaked"' ${toplevel}/etc/systemd/system/envvars-unset.service >/dev/null
+      grep -F 'UnsetEnvironment=FOO' ${toplevel}/etc/systemd/system/envvars-unset.service >/dev/null
+
       [[ ! -e ${toplevel}/etc/systemd/system/foo.socket ]]
       [[ ! -e ${toplevel}/etc/systemd/system/bar.socket ]]
       [[ ! -e ${toplevel}/etc/systemd/system/bar-db.socket ]]
diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
index 2349e9e96a8f..7b5c51bebf6e 100644
--- a/pkgs/build-support/testers/modular-service-compliance.nix
+++ b/pkgs/build-support/testers/modular-service-compliance.nix
@@ -29,6 +29,10 @@ let
     services = {
       svc = {
         process.argv = [ "${coreutils}/bin/true" ];
+        process.environment = {
+          FOO = "bar";
+          DROPPED = null;
+        };
         assertions = [
           {
             assertion = true;
@@ -70,6 +74,19 @@ let
         expected = [ "${coreutils}/bin/true" ];
       };
 
+      # A set environment variable round-trips through process.environment.
+      testProcessEnvironment = {
+        expr = c.process.environment.FOO;
+        expected = "bar";
+      };
+
+      # A null environment variable is preserved as null (unset request),
+      # rather than coerced to a string or dropped from the attrset.
+      testProcessEnvironmentNull = {
+        expr = c.process.environment.DROPPED;
+        expected = null;
+      };
+
       testAssertions = {
         expr = lib.elem {
           assertion = true;
@@ -186,6 +203,9 @@ let
     mkdir -p "$dir"
     echo "$$" > "$dir/pid"
     printf '%s\n' "$@" > "$dir/args"
+    # Record the process's own environment as received from the service
+    # manager (NUL-delimited, as the kernel stores it).
+    "${coreutils}/bin/cat" "/proc/$$/environ" > "$dir/environ"
     exec "${coreutils}/bin/sleep" infinity
   '';
 
@@ -238,6 +258,31 @@ let
         || { echo "${id}: expected arg ${lib.escapeShellArg arg} not found"; cat "${sharedDir}/${id}/args"; exit 1; }
     '') expectedArgs;
 
+  /**
+    Shell snippet: assert that the service's recorded environment contains
+    each `present` entry (an exact `KEY=value` string) and contains no
+    variable named in `absent`.
+  */
+  checkEnv =
+    id:
+    {
+      present ? [ ],
+      absent ? [ ],
+    }:
+    ''
+      # The recorded environ is NUL-delimited; render one entry per line.
+      tr '\0' '\n' < "${sharedDir}/${id}/environ" > "${sharedDir}/${id}/environ.lines"
+    ''
+    + lib.concatMapStrings (entry: ''
+      grep -qxF -- ${lib.escapeShellArg entry} "${sharedDir}/${id}/environ.lines" \
+        || { echo "${id}: expected env ${lib.escapeShellArg entry} not found"; cat "${sharedDir}/${id}/environ.lines"; exit 1; }
+    '') present
+    + lib.concatMapStrings (key: ''
+      if grep -qE ${lib.escapeShellArg "^${key}="} "${sharedDir}/${id}/environ.lines"; then
+        echo "${id}: env variable ${lib.escapeShellArg key} should be unset"; exit 1
+      fi
+    '') absent;
+
   mkTestScript =
     name: text:
     lib.getExe (writeShellApplication {
@@ -330,6 +375,24 @@ in
     );
   };
 
+  environment = mkTest {
+    name = "${namePrefix}-environment";
+    services.test = {
+      process.argv = mkArgv "env" [ ];
+      process.environment = {
+        FOO = "bar";
+        DROPPED = null;
+      };
+    };
+    testExe = mkTestScript "environment" (
+      waitAndCheck "env" [ ]
+      + checkEnv "env" {
+        present = [ "FOO=bar" ];
+        absent = [ "DROPPED" ];
+      }
+    );
+  };
+
   sub-services = mkTest {
     name = "${namePrefix}-sub-services";
     services.a = {
