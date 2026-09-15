From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazaar: 0.9.1 -> 0.9.9
Date: Tue, 15 Sep 2026 13:49:36 +0000
Message-ID: <563589.patch.c33c4d684d4f@nixpkgs.nixlore.dev>
In-Reply-To: <563589@nixpkgs.nixlore.dev>
References: <563589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563589/commits/c33c4d684d4f22cd26dc1510f3d58b6f04e8f632
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazaar/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index 0300802cf929..099362b2042d 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -1,13 +1,15 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitLab,
   blueprint-compiler,
   desktop-file-utils,
+  dbus,
   meson,
   python3,
   ninja,
   pkg-config,
+  vala,
   wrapGAppsHook4,
   appstream,
   flatpak,
@@ -29,12 +31,13 @@
   md4c,
   webkitgtk_6_0,
   libsecret,
+  systemdLibs,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bazaar";
-  version = "0.9.1";
+  version = "0.9.9";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -46,11 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  src = fetchFromGitHub {
-    owner = "bazaar-org";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World";
     repo = "bazaar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9J+XI5JnV8Yfk3xRI/VM5RSG4eMafbw2rBRpPMIu5yA=";
+    hash = "sha256-qmMwlvB8DXNP0SHip1mQoktYFeH/DwfvVtVIny16Ryo=";
   };
 
   nativeBuildInputs = [
@@ -60,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    vala
     wrapGAppsHook4
     (python3.withPackages (p: [
       p.babel
@@ -69,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     appstream
+    dbus
     flatpak
     glib-networking
     gtk4
@@ -87,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     md4c
     webkitgtk_6_0
     libsecret
+    systemdLibs
   ];
 
   postInstall = ''
@@ -112,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "FlatHub-first app store for GNOME";
-    homepage = "https://github.com/kolunmi/bazaar";
+    homepage = "https://gitlab.gnome.org/World/bazaar";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       dtomvan
