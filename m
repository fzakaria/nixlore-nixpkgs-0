From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phodav: 3.0 -> 3.2
Date: Sun, 29 Nov 2026 18:17:15 +0000
Message-ID: <595160.patch.ee0fcb7a160b@nixpkgs.nixlore.dev>
In-Reply-To: <595160@nixpkgs.nixlore.dev>
References: <595160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595160/commits/ee0fcb7a160bf2e20f70eb6ab4fc678fecdff6f5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phodav/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ph/phodav/package.nix b/pkgs/by-name/ph/phodav/package.nix
index c965f5856213..99e6c8e7ab25 100644
--- a/pkgs/by-name/ph/phodav/package.nix
+++ b/pkgs/by-name/ph/phodav/package.nix
@@ -9,11 +9,13 @@
   ninja,
   gnome,
   udevCheckHook,
+  gi-docgen,
+  gobject-introspection,
 }:
 
 stdenv.mkDerivation rec {
   pname = "phodav";
-  version = "3.0";
+  version = "3.2";
 
   outputs = [
     "out"
@@ -23,7 +25,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/phodav/${version}/phodav-${version}.tar.xz";
-    sha256 = "OS7C0G1QMA3P8e8mmiqYUwTim841IAAvyiny7cHRONE=";
+    hash = "sha256-k8mTBmqzrr1bU5urnXMerEOru3UBCciV8VHKPHSl/II=";
   };
 
   nativeBuildInputs = [
@@ -31,6 +33,8 @@ stdenv.mkDerivation rec {
     meson
     ninja
     udevCheckHook
+    gi-docgen
+    gobject-introspection
   ];
 
   buildInputs = [
@@ -40,28 +44,21 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Davahi=disabled"
+    "-Dlitmus=disabled"
     "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
-    "-Dgtk_doc=disabled"
     "-Dudevrulesdir=${placeholder "out"}/lib/udev/rules.d"
   ];
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NIX_LDFLAGS = "-lintl";
+    NIX_CFLAGS_COMPILE = "-D_DARWIN_C_SOURCE";
   };
 
-  doInstallCheck = true;
-
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
     };
   };
 
-  # We need to do this in pre-configure before the data/ folder disappears.
-  preConfigure = ''
-    install -vDt $out/lib/udev/rules.d/ data/*-spice-webdavd.rules
-  '';
-
   meta = {
     description = "WebDav server implementation and library using libsoup";
     homepage = "https://gitlab.gnome.org/GNOME/phodav";
