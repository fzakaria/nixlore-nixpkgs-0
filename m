From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn: add update script
Date: Sun, 15 Nov 2026 13:33:41 +0000
Message-ID: <588600.patch.bb183dcb07be@nixpkgs.nixlore.dev>
In-Reply-To: <588600@nixpkgs.nixlore.dev>
References: <588600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588600/commits/bb183dcb07bef22eba209da96890b950bc6d23d0
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad-vpn/package.nix |  7 ++++++-
 pkgs/by-name/mu/mullvad/package.nix     | 17 ++++++++++++++++-
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 54f0ad1873f0..41ba3638f25e 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -14,6 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mullvad-vpn";
+  # nixpkgs-update: no auto update
   inherit (mullvad) src version;
 
   npmDepsHash = "sha256-CKhPOV0Nd/YoTXqbTQOFrKp3QUacrTJ/B+oEkuFMWsM=";
@@ -110,7 +111,11 @@ buildNpmPackage (finalAttrs: {
     terminal = false;
   });
 
-  passthru.hasMullvadGUI = true;
+  passthru = {
+    hasMullvadGUI = true;
+    # Updates mullvad and this package together.
+    inherit (mullvad) updateScript;
+  };
 
   meta = {
     homepage = "https://mullvad.net/";
diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
index d27ccbaa6ae3..1cae1a69faa8 100644
--- a/pkgs/by-name/mu/mullvad/package.nix
+++ b/pkgs/by-name/mu/mullvad/package.nix
@@ -14,6 +14,8 @@
   rust-jemalloc-sys,
   versionCheckHook,
   makeBinaryWrapper,
+  mullvad-vpn,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -109,7 +111,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     versionCheckHook
   ];
 
-  passthru.hasMullvadDaemon = true;
+  passthru = {
+    hasMullvadDaemon = true;
+    gui = mullvad-vpn;
+    updateScript = nix-update-script {
+      attrPath = "mullvad";
+      extraArgs = [
+        "--subpackage"
+        "gui"
+        # Skip beta and android/* tags.
+        "--version-regex"
+        "^(\\d{4}\\.\\d+)$"
+      ];
+    };
+  };
 
   meta = {
     description = "Mullvad VPN daemon and command-line interface";
