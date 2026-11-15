From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus_java: enable __structuredAttrs, strictDeps, cleanup
Date: Sun, 15 Nov 2026 08:08:28 +0000
Message-ID: <588509.patch.3aafb6d8f517@nixpkgs.nixlore.dev>
In-Reply-To: <588509@nixpkgs.nixlore.dev>
References: <588509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588509/commits/3aafb6d8f517bb56c573deed86c74e2966dd5586
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus_java/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/db/dbus_java/package.nix b/pkgs/by-name/db/dbus_java/package.nix
index ac48e9a32479..804482a2f154 100644
--- a/pkgs/by-name/db/dbus_java/package.nix
+++ b/pkgs/by-name/db/dbus_java/package.nix
@@ -11,6 +11,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "dbus-java";
   version = "2.7";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "https://dbus.freedesktop.org/releases/dbus-java/dbus-java-${finalAttrs.version}.tar.gz";
     sha256 = "0cyaxd8x6sxmi6pklkkx45j311a6w51fxl4jc5j3inc4cailwh5y";
@@ -23,18 +26,19 @@ stdenv.mkDerivation (finalAttrs: {
     JAVAUNIXLIBDIR = "${libmatthew_java}/lib/jni";
     JAVAUNIXJARDIR = "${libmatthew_java}/share/java";
   };
-  buildInputs = [
+
+  nativeBuildInputs = [
     gettext
     jdk8
   ];
+
   # I'm too lazy to build the documentation
-  preBuild = ''
-    sed -i -e "s|all: bin doc man|all: bin|" \
-           -e "s|install: install-bin install-man install-doc|install: install-bin|" Makefile
-  '';
+  buildFlags = [ "bin" ];
+  installTargets = [ "install-bin" ];
 
   meta = {
     platforms = lib.platforms.linux;
     license = lib.licenses.afl21;
+    homepage = "https://dbus.freedesktop.org/doc/dbus-java/";
   };
 })
