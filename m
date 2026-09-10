From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/distccd: init
Date: Thu, 10 Sep 2026 14:22:56 +0000
Message-ID: <561932.patch.d898120039be@nixpkgs.nixlore.dev>
In-Reply-To: <561932@nixpkgs.nixlore.dev>
References: <561932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561932/commits/d898120039be732c6995d67a7a7251e7d7f149eb
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/distccd.nix                       | 71 +++++++++++++++++++
 .../development/tools/misc/distcc/default.nix |  2 +
 3 files changed, 74 insertions(+)
 create mode 100644 nixos/tests/distccd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 294a9e6f9e91..8e79e9d87179 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -542,6 +542,7 @@ in
     imports = [ ./discourse.nix ];
     _module.args.package = pkgs.discourseAllPlugins;
   };
+  distccd = runTest ./distccd.nix;
   dnscrypt-proxy = runTestOn [ "x86_64-linux" ] ./dnscrypt-proxy.nix;
   dnsdist = import ./dnsdist.nix { inherit pkgs runTest; };
   doas = runTest ./doas.nix;
diff --git a/nixos/tests/distccd.nix b/nixos/tests/distccd.nix
new file mode 100644
index 000000000000..c90d3bbeb1c6
--- /dev/null
+++ b/nixos/tests/distccd.nix
@@ -0,0 +1,71 @@
+{
+  pkgs,
+  lib,
+  containers,
+  ...
+}:
+{
+  name = "distccd";
+  meta.maintainers = [ lib.maintainers.h7x4 ];
+
+  containers = {
+    server =
+      { containers, ... }:
+      {
+        services.distccd = {
+          enable = true;
+          allowedClients = [ containers.client.networking.primaryIPAddress ];
+          logLevel = "info";
+          openFirewall = true;
+        };
+      };
+
+    client =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = with pkgs; [
+          distcc
+          gcc
+        ];
+
+        environment.variables = {
+          DISTCC_HOSTS = "server";
+          # Don't compile locally
+          DISTCC_FALLBACK = "0";
+        };
+      };
+  };
+
+  testScript =
+    let
+      hello = pkgs.writeText "hello.c" ''
+        #include <stdio.h>
+
+        int main(void) {
+          printf("hello from distcc\n");
+          return 0;
+        }
+      '';
+    in
+    ''
+      start_all()
+
+      server.wait_for_unit("distccd.service")
+      server.wait_for_open_port(3632)
+
+      client.systemctl("start network-online.target")
+      client.wait_for_unit("network-online.target")
+      client.succeed("ping -n -c 1 server")
+
+      with subtest("Compile a C program on the client, offloading to the server"):
+          client.succeed("cd /tmp && distcc gcc -c ${hello} -o hello.o")
+          client.succeed("cd /tmp && gcc hello.o -o hello && ./hello")
+
+      with subtest("Verify with server logs that it ran the compilation"):
+          journal = server.succeed("journalctl -u distccd --no-pager")
+          assert "COMPILE_OK" in journal, f"distccd did not report a successful compile:\n{journal}"
+          assert (
+              "${containers.client.networking.primaryIPAddress}" in journal
+          ), f"distccd did not serve the client:\n{journal}"
+    '';
+}
diff --git a/pkgs/development/tools/misc/distcc/default.nix b/pkgs/development/tools/misc/distcc/default.nix
index 26d7a72f675b..54c88d3e4976 100644
--- a/pkgs/development/tools/misc/distcc/default.nix
+++ b/pkgs/development/tools/misc/distcc/default.nix
@@ -16,6 +16,7 @@
   libiberty_static,
   runtimeShell,
   gitUpdater,
+  nixosTests,
   sysconfDir ? "", # set this parameter to override the default value $out/etc
   static ? false,
 }:
@@ -97,6 +98,7 @@ let
           fi
         '');
 
+      tests.nixos = nixosTests.distccd;
       updateScript = gitUpdater {
         rev-prefix = "v";
       };
