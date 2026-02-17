From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.relay-server: init
Date: Tue, 17 Feb 2026 05:39:05 +0000
Message-ID: <491293.patch.2ee78201a711@nixpkgs.nixlore.dev>
In-Reply-To: <491293@nixpkgs.nixlore.dev>
References: <491293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491293/commits/2ee78201a71137cddd072a1e454227575daf7df4
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/relay-server.nix      | 15 ++++++++++++-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/relay-server.nix                  | 22 +++++++++++++++++++
 pkgs/by-name/re/relay-server/package.nix      |  3 +++
 4 files changed, 40 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/relay-server.nix

diff --git a/nixos/modules/services/networking/relay-server.nix b/nixos/modules/services/networking/relay-server.nix
index a26a3f1bf14b..7969d90b6f9e 100644
--- a/nixos/modules/services/networking/relay-server.nix
+++ b/nixos/modules/services/networking/relay-server.nix
@@ -146,13 +146,26 @@ in
         CapabilityBoundingSet = "";
         DevicePolicy = "closed";
         LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProcSubset = "pid";
         ProtectClock = true;
         ProtectControlGroups = true;
-        ProtectHostUserNamespaces = true;
+        ProtectHome = true;
+        ProtectHostname = true;
         ProtectKernelLogs = true;
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
         ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 343500f195e2..222e6818af0e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1399,6 +1399,7 @@ in
   redlib = runTest ./redlib.nix;
   redmine = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./redmine.nix { };
   refind = runTest ./refind.nix;
+  relay-server = runTest ./relay-server.nix;
   remark42 = runTest ./remark42.nix;
   renovate = runTest ./renovate.nix;
   repath-studio = runTest ./repath-studio.nix;
diff --git a/nixos/tests/relay-server.nix b/nixos/tests/relay-server.nix
new file mode 100644
index 000000000000..33d01e3ed807
--- /dev/null
+++ b/nixos/tests/relay-server.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+
+{
+  name = "relay-server";
+  meta.maintainers = with lib.maintainers; [ sweenu ];
+
+  nodes.machine = {
+    services.relay-server = {
+      enable = true;
+    };
+  };
+
+  testScript =
+    let
+      port = 8080;
+    in
+    ''
+      machine.wait_for_unit("relay-server.service")
+      machine.wait_for_open_port(${builtins.toString port})
+      machine.succeed("curl --fail http://localhost:${builtins.toString port}/ready")
+    '';
+}
diff --git a/pkgs/by-name/re/relay-server/package.nix b/pkgs/by-name/re/relay-server/package.nix
index 068f76e7dbf9..7f6153dad5f2 100644
--- a/pkgs/by-name/re/relay-server/package.nix
+++ b/pkgs/by-name/re/relay-server/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -32,6 +33,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Sets the value of the "relay-server-version" HTTP response header
   env.GIT_VERSION = finalAttrs.version;
 
+  passthru.tests.nixos = nixosTests.relay-server;
+
   meta = {
     description = "Self-hosted document collaboration server for Relay.md";
     homepage = "https://github.com/No-Instructions/relay-server";
