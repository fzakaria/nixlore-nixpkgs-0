From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] anilibria-winmaclinux: fix darwin build
Date: Wed, 02 Sep 2026 23:15:01 +0000
Message-ID: <559318.patch.01be69fc41eb@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/01be69fc41eb35925ff7970d8bee39df9ccdf3cc
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/anilibria-winmaclinux/package.nix        | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anilibria-winmaclinux/package.nix b/pkgs/by-name/an/anilibria-winmaclinux/package.nix
index c3a52822ac43..6416bac02f93 100644
--- a/pkgs/by-name/an/anilibria-winmaclinux/package.nix
+++ b/pkgs/by-name/an/anilibria-winmaclinux/package.nix
@@ -11,6 +11,7 @@
   makeDesktopItem,
   copyDesktopItems,
   mpv-unwrapped,
+  makeWrapper,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,7 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./0001-disable-version-check.patch
     (fetchpatch {
-      name = "0002-fixed-qt6-folder-modal.patch";
+      # https://github.com/anilibria/anilibria-winmaclinux/pull/231
+      name = "0002-do_not_override_pkg-config_when_building_via_nix.patch";
+      url = "https://github.com/anilibria/anilibria-winmaclinux/commit/5ce7429c35fb05334496b5a200058b7952e9aef6.patch";
+      hash = "sha256-OgQLOmHnRZiyH11YIoCx1XeIVLi6wWdoeuV9K80Lgio=";
+      stripLen = 1;
+    })
+    (fetchpatch {
+      name = "0003-fixed-qt6-folder-modal.patch";
       url = "https://github.com/anilibria/anilibria-winmaclinux/commit/adb4f7e5447d733fc3042f4bff25224ed726f3e6.patch";
       hash = "sha256-6/oXAObmXS+GKjjLNneMIj2gtKNvz6zHshWDYPv4agY=";
       stripLen = 1;
@@ -57,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     qt6Packages.wrapQtAppsHook
     copyDesktopItems
+    makeWrapper
   ];
 
   buildInputs = [
@@ -73,6 +82,12 @@ stdenv.mkDerivation (finalAttrs: {
     gstreamer
   ]);
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir $out/Applications
+    mv $out/AniLiberty.app $out/Applications/
+    makeWrapper $out/Applications/AniLiberty.app/Contents/MacOS/AniLiberty $out/bin/${finalAttrs.meta.mainProgram}
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "AniLiberty";
