From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] nixos/tests/containers-nested: test with and without nix
Date: Mon, 04 May 2026 21:31:41 +0000
Message-ID: <516645.patch.a48c9fb48f91@nixpkgs.nixlore.dev>
In-Reply-To: <516645@nixpkgs.nixlore.dev>
References: <516645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516645/commits/a48c9fb48f91c5db753c9a4cfc62c06b3ea6152c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By disabling nix in the other test cases, we'd lose coverage of the
with-nix configuration.
As most tests don't need nix anyway, I've picked this one to parameterize,
because it seems to be the most interesting one for it.
---
 nixos/tests/all-tests.nix         |  4 ++
 nixos/tests/containers-nested.nix | 98 ++++++++++++++++++++++++++++---
 2 files changed, 95 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 86c05598be91..0b7ae4933790 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -442,6 +442,10 @@ in
   containers-macvlans = runTest ./containers-macvlans.nix;
   containers-names = runTest ./containers-names.nix;
   containers-nested = runTest ./containers-nested.nix;
+  containers-nested-nix = runTest {
+    imports = [ ./containers-nested.nix ];
+    params.nix = true;
+  };
   containers-physical_interfaces = runTest ./containers-physical_interfaces.nix;
   containers-portforward = runTest ./containers-portforward.nix;
   containers-reloadable = runTest ./containers-reloadable.nix;
diff --git a/nixos/tests/containers-nested.nix b/nixos/tests/containers-nested.nix
index 363332dc5853..b359a6bb365c 100644
--- a/nixos/tests/containers-nested.nix
+++ b/nixos/tests/containers-nested.nix
@@ -1,27 +1,54 @@
 # Test for NixOS' container nesting.
 
-{ pkgs, ... }:
 {
-  name = "nested";
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  system = config.nodes.machine.nixpkgs.hostPlatform.system;
+in
+{
+  options = {
+    params.nix = lib.mkOption {
+      description = "Whether to enable nix on host and containers - we test both variants";
+      type = lib.types.bool;
+      default = false; # In line with all-tests.nix / tag(no-nix-by-default)
+    };
+  };
+  config.name = "nested";
 
-  meta = with pkgs.lib.maintainers; {
+  config.meta = with pkgs.lib.maintainers; {
     maintainers = [ sorki ];
   };
 
-  nodes.machine =
+  config.nodes.machine =
     { lib, ... }:
     let
       makeNested = subConf: {
+        # NOTE: outer container is also called "nested"!
         containers.nested = {
           autoStart = true;
           privateNetwork = true;
-          config = subConf;
+          config = {
+            imports = [ subConf ];
+            nix.enable = config.params.nix;
+            nix.settings.substitute = false;
+          };
         };
+        # host or level 1
+        nix.enable = config.params.nix;
       };
     in
-    makeNested (makeNested { });
+    {
+      imports = [
+        (makeNested (makeNested { }))
+      ];
+      nix.settings.substitute = false;
+    };
 
-  testScript = ''
+  config.testScript = ''
     machine.start()
     machine.wait_for_unit("container@nested.service")
     machine.succeed("systemd-run --pty --machine=nested -- machinectl list | grep nested")
@@ -30,5 +57,62 @@
             "systemd-run --pty --machine=nested -- systemd-run --pty --machine=nested -- systemctl status"
         )
     )
+
+    ${lib.optionalString config.params.nix ''
+      def check_path(path):
+          # result is available on host
+          machine.succeed(f"""
+            stat {path}
+          """)
+          # result is available on container
+          # invocation by absolute path because systemd-run is quite minimal
+          machine.succeed(f"""
+            systemd-run --machine=nested --pipe --wait -- /run/current-system/sw/bin/stat {path}
+          """)
+          # result is available on nested container
+          machine.succeed(f"""
+            systemd-run --machine=nested --pipe --wait  -- systemd-run --machine=nested --pipe --wait -- /run/current-system/sw/bin/stat {path}
+          """)
+
+      with subtest("nix store sharing"):
+          with subtest("built on host"):
+              build = machine.succeed("""
+                nix-build --expr 'derivation {
+                  name = "buildprobe-0";
+                  system = "${system}";
+                  builder = "/bin/sh";
+                  args = [ "-c" "echo ok 0 >$out" ];
+                }'
+              """)
+              check_path(build)
+
+          with subtest("built on container layer 1"):
+              build = machine.succeed("""
+                systemd-run --machine=nested --pipe --wait -- \
+                  /bin/sh -l -c 'exec $0 "$@"' \
+                  /run/current-system/sw/bin/nix-build --expr 'derivation {
+                    name = "buildprobe-1";
+                    system = "${system}";
+                    builder = "/bin/sh";
+                    args = [ "-c" "echo ok 1 >$out" ];
+                  }'
+              """)
+              check_path(build)
+
+          with subtest("built on container layer 2"):
+              build = machine.succeed("""
+                systemd-run --machine=nested --pipe --wait -- \
+                  systemd-run --machine=nested --pipe --wait -- \
+                  /bin/sh -l -c 'exec $0 "$@"' \
+                  /run/current-system/sw/bin/nix-build --expr 'derivation {
+                    name = "buildprobe-2";
+                    system = "${system}";
+                    builder = "/bin/sh";
+                    args = [ "-c" "echo ok 2 >$out" ];
+                  }'
+              """)
+              check_path(build)
+
+    ''}
   '';
 }
