From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.daed: init
Date: Fri, 17 Apr 2026 13:10:16 +0000
Message-ID: <510895.patch.f8bc35b21595@nixpkgs.nixlore.dev>
In-Reply-To: <510895@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895/commits/f8bc35b2159566f640c440572259f7fb036b4568
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/daed.nix             | 28 ++++++++++++++++++++++++++++
 pkgs/by-name/da/daed/package.nix |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 nixos/tests/daed.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 247bc1c6fdd0..a6f17f20a3bd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -463,6 +463,7 @@ in
   custom-ca = import ./custom-ca.nix { inherit pkgs runTest; };
   cyrus-imap = runTest ./cyrus-imap.nix;
   dae = runTest ./dae.nix;
+  daed = runTest ./daed.nix;
   darling-dmg = runTest ./darling-dmg.nix;
   dashy = runTest ./web-apps/dashy.nix;
   davis = runTest ./davis.nix;
diff --git a/nixos/tests/daed.nix b/nixos/tests/daed.nix
new file mode 100644
index 000000000000..9814dd0b7ae0
--- /dev/null
+++ b/nixos/tests/daed.nix
@@ -0,0 +1,28 @@
+{ lib, ... }:
+{
+
+  name = "daed";
+
+  meta = {
+    maintainers = with lib.maintainers; [ ccicnce113424 ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.curl ];
+      services.daed = {
+        enable = true;
+        listen = "127.0.0.1:2023";
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("daed.service")
+
+    machine.wait_for_open_port(2023)
+
+    machine.succeed("curl --fail --max-time 10 http://127.0.0.1:2023")
+  '';
+
+}
diff --git a/pkgs/by-name/da/daed/package.nix b/pkgs/by-name/da/daed/package.nix
index 823c19ca7602..9b813b9ce569 100644
--- a/pkgs/by-name/da/daed/package.nix
+++ b/pkgs/by-name/da/daed/package.nix
@@ -9,6 +9,7 @@
   fetchFromGitHub,
   lib,
   _experimental-update-script-combinators,
+  nixosTests,
   nix-update-script,
 }:
 let
@@ -107,6 +108,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     inherit (finalAttrs) web;
+    tests = { inherit (nixosTests) daed; };
     updateScript = _experimental-update-script-combinators.sequence [
       (nix-update-script {
         attrPath = "daed.web";
