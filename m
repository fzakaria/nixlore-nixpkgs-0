From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/yamtrack: init tests
Date: Wed, 18 Mar 2026 15:08:37 +0000
Message-ID: <501051.patch.ca440e49083d@nixpkgs.nixlore.dev>
In-Reply-To: <501051@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051/commits/ca440e49083dc7dca9058411b72f3d699ac0a5e1
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/web-apps/yamtrack.nix    | 34 ++++++++++++++++++++++++++++
 pkgs/by-name/ya/yamtrack/package.nix |  4 ++++
 3 files changed, 39 insertions(+)
 create mode 100644 nixos/tests/web-apps/yamtrack.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ef287a336832..54b74bf625b7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2067,6 +2067,7 @@ in
   xss-lock = runTest ./xss-lock.nix;
   xterm = runTest ./xterm.nix;
   xxh = runTest ./xxh.nix;
+  yamtrack = runTest ./web-apps/yamtrack.nix;
   yarr = runTest ./yarr.nix;
   yb = pkgs.callPackage ./yb.nix { inherit (pkgs.yb.passthru) ybPivHarnessTests; };
   ydotool = import ./ydotool.nix {
diff --git a/nixos/tests/web-apps/yamtrack.nix b/nixos/tests/web-apps/yamtrack.nix
new file mode 100644
index 000000000000..ed7c73e85c50
--- /dev/null
+++ b/nixos/tests/web-apps/yamtrack.nix
@@ -0,0 +1,34 @@
+{ lib, ... }:
+
+{
+  name = "yamtrack";
+
+  nodes.machine = {
+    services.yamtrack = {
+      enable = true;
+      port = 8002;
+    };
+    networking.firewall.allowedTCPPorts = [ 80 ];
+  };
+
+  testScript = ''
+    machine.wait_for_unit('yamtrack.target')
+
+    @polling_condition
+    def yamtrack_running():
+      machine.fail("systemctl is-failed yamtrack-migrate")
+      machine.fail("systemctl is-failed yamtrack-main")
+
+    with yamtrack_running: # type: ignore[union-attr]
+      machine.wait_for_open_port(8002) # yamtrack
+      machine.wait_for_open_port(80) # nginx
+
+      res = machine.succeed("curl http://yamtrack.localhost -L")
+      assert "Yamtrack" in res
+
+      res = machine.succeed("curl http://yamtrack.localhost/static/css/main.css")
+      assert "font-family" in res
+  '';
+
+  meta.maintainers = with lib.maintainers; [ dav-wolff ];
+}
diff --git a/pkgs/by-name/ya/yamtrack/package.nix b/pkgs/by-name/ya/yamtrack/package.nix
index 335bc886966f..3ba586f75c15 100644
--- a/pkgs/by-name/ya/yamtrack/package.nix
+++ b/pkgs/by-name/ya/yamtrack/package.nix
@@ -4,6 +4,7 @@
   python3,
   fetchFromGitHub,
   makeWrapper,
+  nixosTests,
 }:
 let
   python = python3.withPackages (
@@ -115,6 +116,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
+    tests = {
+      inherit (nixosTests) yamtrack;
+    };
     inherit python;
     staticFiles = "${finalAttrs.finalPackage}/lib/yamtrack/staticfiles";
   };
