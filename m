From: "wakitzinho" <236054335+wakitzinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rufix: add update script and install check
Date: Fri, 04 Dec 2026 13:34:28 +0000
Message-ID: <597505.patch.90c0bfe52467@nixpkgs.nixlore.dev>
In-Reply-To: <597505@nixpkgs.nixlore.dev>
References: <597505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597505/commits/90c0bfe52467c764e0057fb35f3f9a73906f43f7
X-GitHub-Login: wakitzinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufix/package.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rufix/package.nix b/pkgs/by-name/ru/rufix/package.nix
index 213fa1875baa..6bf92b54551c 100644
--- a/pkgs/by-name/ru/rufix/package.nix
+++ b/pkgs/by-name/ru/rufix/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  nix-update-script,
+  versionCheckHook,
   pkg-config,
   cmake,
   wayland-protocols,
@@ -83,10 +85,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # The GUI is a workspace member; cargoInstallHook only installs the root crate.
   cargoBuildFlags = [ "--workspace" ];
 
-  nativeBuildInputs = [ pkg-config cmake wayland-protocols makeWrapper ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    wayland-protocols
+    makeWrapper
+  ];
   buildInputs = guiLibs;
 
-  nativeCheckInputs = [ cdrtools p7zip wimlib dosfstools ];
+  nativeCheckInputs = [
+    cdrtools
+    p7zip
+    wimlib
+    dosfstools
+  ];
 
   postInstall = ''
     install -Dm755 target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/rufix-gui \
@@ -107,6 +122,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     done
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Linux Rufus-like bootable Windows USB creator with unattended setup studio";
     homepage = "https://github.com/LarpEnterprises/rufix";
