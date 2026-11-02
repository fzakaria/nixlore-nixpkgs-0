From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osdlyrics: 0.5.16 -> 0.6.0
Date: Mon, 02 Nov 2026 23:14:39 +0000
Message-ID: <582458.patch.757d9a14019d@nixpkgs.nixlore.dev>
In-Reply-To: <582458@nixpkgs.nixlore.dev>
References: <582458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582458/commits/757d9a14019d4e65a3d44fa00ea6c6ffa5fabd35
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osdlyrics/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/os/osdlyrics/package.nix b/pkgs/by-name/os/osdlyrics/package.nix
index 02ddc77ee7a3..5744c508b030 100644
--- a/pkgs/by-name/os/osdlyrics/package.nix
+++ b/pkgs/by-name/os/osdlyrics/package.nix
@@ -10,22 +10,25 @@
   wrapGAppsNoGuiHook,
 
   glib,
-  gtk2,
+  gtk3,
   dbus-glib,
+  libayatana-appindicator,
   libnotify,
   python3,
   runtimeShell,
+
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osdlyrics";
-  version = "0.5.16";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "osdlyrics";
     repo = "osdlyrics";
-    rev = finalAttrs.version;
-    hash = "sha256-GvvFtpiuWuHh1dxd7Hd9F9M0WyVOtN0LxZJzGGB0mVA=";
+    tag = finalAttrs.version;
+    hash = "sha256-9/yl7UHd8fx/8IofeGRFQBCTIhKKYFZDV1zoQ6aikDA=";
   };
 
   nativeBuildInputs = [
@@ -38,8 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    gtk2
+    gtk3
     dbus-glib
+    libayatana-appindicator
     libnotify
     python3.pkgs.wrapPython
     (python3.withPackages (
@@ -84,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Standalone lyrics fetcher/displayer";
     homepage = "https://github.com/osdlyrics/osdlyrics";
