From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] girara: cleanup and modernize
Date: Mon, 28 Sep 2026 22:58:33 +0000
Message-ID: <568046.patch.40d75222d10b@nixpkgs.nixlore.dev>
In-Reply-To: <568046@nixpkgs.nixlore.dev>
References: <568046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568046/commits/40d75222d10b379af453dc1d9ee5ce1d298b7db0
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix tests
- removes several unnecessary dependencies
- add strictDeps and __structuredAttrs
---
 pkgs/by-name/gi/girara/package.nix | 37 ++++--------------------------
 1 file changed, 5 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/gi/girara/package.nix b/pkgs/by-name/gi/girara/package.nix
index 9763bfef51c5..c5f65ac0ccec 100644
--- a/pkgs/by-name/gi/girara/package.nix
+++ b/pkgs/by-name/gi/girara/package.nix
@@ -5,23 +5,18 @@
   meson,
   ninja,
   pkg-config,
-  check,
-  dbus,
-  xvfb-run,
   glib,
-  gtk3,
-  gettext,
-  libiconv,
-  json-glib,
-  libintl,
-  zathura,
   gitUpdater,
+  zathura,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "girara";
   version = "2026.07.18";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "dev"
@@ -38,25 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    gettext
-    check
-    dbus
-    glib # for glib-compile-resources
   ];
 
   buildInputs = [
-    libintl
-    libiconv
-    json-glib
-  ];
-
-  propagatedBuildInputs = [
     glib
-    gtk3
-  ];
-
-  nativeCheckInputs = [
-    xvfb-run
   ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
@@ -65,13 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-Ddocs=disabled" # docs do not seem to be installed
   ];
 
-  checkPhase = ''
-    export NO_AT_BRIDGE=1
-    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
-      --config-file=${dbus}/share/dbus-1/session.conf \
-      meson test --print-errorlogs
-  '';
-
   passthru = {
     updateScript = gitUpdater { };
     tests = {
@@ -87,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
       that focuses on simplicity and minimalism.
     '';
     license = lib.licenses.zlib;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ mithicspirit ];
   };
 })
