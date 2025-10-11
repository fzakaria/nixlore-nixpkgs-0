From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] nixos/tests/victorialogs: init
Date: Sat, 11 Oct 2025 21:21:24 +0000
Message-ID: <451137.patch.72c1ad759992@nixpkgs.nixlore.dev>
In-Reply-To: <451137@nixpkgs.nixlore.dev>
References: <451137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451137/commits/72c1ad75999227b13aa40b478ad6f5e3cb0036f7
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f9e587d444f7fbab1d10bacaff787051a4f31e9)
---
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/victorialogs.nix             | 26 ++++++++++++++++++++++++
 pkgs/by-name/vi/victorialogs/package.nix |  5 +++++
 3 files changed, 32 insertions(+)
 create mode 100644 nixos/tests/victorialogs.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1c64ff4bda80..cfe872840b75 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1458,6 +1458,7 @@ in
   vector = handleTest ./vector { };
   velocity = runTest ./velocity.nix;
   vengi-tools = handleTest ./vengi-tools.nix { };
+  victorialogs = runTest ./victorialogs.nix;
   victoriametrics = handleTest ./victoriametrics { };
   vikunja = handleTest ./vikunja.nix { };
   virtualbox = handleTestOn [ "x86_64-linux" ] ./virtualbox.nix { };
diff --git a/nixos/tests/victorialogs.nix b/nixos/tests/victorialogs.nix
new file mode 100644
index 000000000000..9545b61c402f
--- /dev/null
+++ b/nixos/tests/victorialogs.nix
@@ -0,0 +1,26 @@
+{ lib, ... }:
+{
+  name = "victorialogs";
+  meta.maintainers = with lib.maintainers; [ marie ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.victorialogs.enable = true;
+
+      services.journald.upload = {
+        enable = true;
+        settings = {
+          Upload.URL = "http://localhost:9428/insert/journald";
+        };
+      };
+      environment.systemPackages = [ pkgs.curl ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("victorialogs.service")
+
+    machine.succeed("echo 'meow' | systemd-cat -p info")
+    machine.wait_until_succeeds("curl --fail http://localhost:9428/select/logsql/query -d 'query=\"meow\"' | grep meow")
+  '';
+}
diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
index a6b2105685cb..a84434bc9520 100644
--- a/pkgs/by-name/vi/victorialogs/package.nix
+++ b/pkgs/by-name/vi/victorialogs/package.nix
@@ -56,6 +56,11 @@ buildGoModule (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   passthru = {
+    tests = {
+      inherit (nixosTests)
+        victorialogs
+        ;
+    };
     updateScript = nix-update-script {
       extraArgs = [ "--version-regex=(.*)-victorialogs" ];
     };
