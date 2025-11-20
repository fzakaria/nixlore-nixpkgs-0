From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] valent: cleanup
Date: Thu, 20 Nov 2025 21:10:56 +0000
Message-ID: <463558.patch.d5b390c61e84@nixpkgs.nixlore.dev>
In-Reply-To: <463558@nixpkgs.nixlore.dev>
References: <463558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463558/commits/d5b390c61e84822d9ee6d93452d425265213e1ef
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valent/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/valent/package.nix b/pkgs/by-name/va/valent/package.nix
index 7393981313a6..0b78dddad971 100644
--- a/pkgs/by-name/va/valent/package.nix
+++ b/pkgs/by-name/va/valent/package.nix
@@ -23,6 +23,7 @@
   pipewire,
   pulseaudio,
   tinysparql,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     desktop-file-utils
     gobject-introspection
@@ -69,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "plugin_bluez" true)
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Implementation of the KDE Connect protocol, built on GNOME platform libraries";
     mainProgram = "valent";
@@ -90,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
       ```
     '';
     homepage = "https://valent.andyholmes.ca";
-    changelog = "https://github.com/andyholmes/valent/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/andyholmes/valent/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = with lib.licenses; [
       gpl3Plus
       cc0
