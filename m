From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud-client: 34.0.4 -> 35.0.0
Date: Fri, 02 Oct 2026 12:25:15 +0000
Message-ID: <569426.patch.5edc912d2c98@nixpkgs.nixlore.dev>
In-Reply-To: <569426@nixpkgs.nixlore.dev>
References: <569426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569426/commits/5edc912d2c98ddab128f26bd7d692fd5b7528f59
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nextcloud-releases/desktop/compare/v34.0.4...v35.0.0

Changelog: https://github.com/nextcloud/desktop/releases/tag/v35.0.0
---
 pkgs/by-name/ne/nextcloud-client/package.nix | 26 +++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index e208836ed3ac..9ffd4c020e48 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -13,6 +13,7 @@
   librsvg,
   libsecret,
   openssl,
+  openvfs,
   pcre2,
   pkg-config,
   sphinx,
@@ -23,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextcloud-client";
-  version = "34.0.4";
+  version = "35.0.0";
 
   outputs = [
     "out"
@@ -34,9 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nextcloud-releases";
     repo = "desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5qHhhMpgmdfNCO88ZtEtE+HcqeTOgxPUXYb8cgC6YiA=";
+    hash = "sha256-DtdQ0PbICVYSBbUMGI/iYMjJym44E1yCAiD68oo+Cwc=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   patches = [
     ./0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
   ];
@@ -68,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libp11
     libsecret
     openssl
+    openvfs
     pcre2
     qt6Packages.qt5compat
     qt6Packages.qtbase
@@ -81,9 +86,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "${lib.makeLibraryPath [ libsecret ]}"
     # make xdg-open overridable at runtime
-    "--suffix PATH : ${lib.makeBinPath [ xdg-utils ]}"
+    "--suffix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [ xdg-utils ]}"
   ];
 
   cmakeFlags = [
@@ -97,6 +108,13 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     changelog = "https://github.com/nextcloud/desktop/releases/tag/v${finalAttrs.version}";
     description = "Desktop sync client for Nextcloud";
+    longDescription = ''
+      It is highly recommend to link the default config to avoid that file managers download all files when indexing directories and creating thumbnails:
+
+      ```
+      environment.etc."xdg/openvfs/config.json".source = "''${pkgs.openvfs}/etc/xdg/openvfs/config.json";
+      ```
+    '';
     homepage = "https://nextcloud.com";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
