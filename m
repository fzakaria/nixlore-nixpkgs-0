From: "Andrea Ciceri" <andrea@ciceri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] amule: 3.0.1 -> 3.1.0
Date: Wed, 30 Sep 2026 17:12:27 +0000
Message-ID: <568736.patch.ad36ec91f700@nixpkgs.nixlore.dev>
In-Reply-To: <568736@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736/commits/ad36ec91f70048f8132566a0cd1ff7452c52cb14
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (claude-opus-5-5)
---
 pkgs/by-name/am/amule/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/am/amule/package.nix b/pkgs/by-name/am/amule/package.nix
index d3003981d726..8c2be82394fe 100644
--- a/pkgs/by-name/am/amule/package.nix
+++ b/pkgs/by-name/am/amule/package.nix
@@ -2,6 +2,7 @@
   monolithic ? true, # build monolithic amule
   enableDaemon ? false, # build amule daemon
   httpServer ? false, # build web interface for the daemon
+  apiServer ? false, # build REST API daemon and its Web UI
   client ? false, # build amule remote gui
   textClient ? false, # build amule remote command line client
   mainProgram ? "amule",
@@ -24,6 +25,7 @@
   libmaxminddb,
   libpng,
   pkg-config,
+  python3,
   readline,
   nix-update-script,
   writeShellScript,
@@ -44,22 +46,24 @@ let
 in
 
 # daemon, clients and web interface are not built monolithic
-assert monolithic || (!monolithic && (enableDaemon || client || textClient || httpServer));
+assert
+  monolithic || (!monolithic && (enableDaemon || client || textClient || httpServer || apiServer));
 
 stdenv.mkDerivation (finalAttrs: {
   pname =
     "amule"
     + lib.optionalString httpServer "-web"
+    + lib.optionalString apiServer "-api"
     + lib.optionalString enableDaemon "-daemon"
     + lib.optionalString client "-gui"
     + lib.optionalString textClient "-cmd";
-  version = "3.0.1";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "amule-org";
     repo = "amule";
     tag = finalAttrs.version;
-    hash = "sha256-zLd8mt+dYEilGcFn3qspZv5EkZ4TmBbKgvgcuSvswFk=";
+    hash = "sha256-IO0sAqCEWNsLtf7jQUHOAbCs50M13KN1vVSO2lBG7d0=";
   };
 
   __structuredAttrs = true;
@@ -69,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     gettext
     pkg-config
+    python3
   ];
 
   postPatch =
@@ -80,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     # which neither the modern SDK libedit headers nor GNU readline 8.3
     # provide; both declare rl_completion_entry_function with the typedef
     # used here.
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && (textClient || httpServer)) ''
+    + lib.optionalString (stdenv.hostPlatform.isDarwin && (textClient || httpServer || apiServer)) ''
       substituteInPlace src/ExternalConnector.cpp \
         --replace-fail "(Function *)&command_completion" "(rl_compentry_func_t *)&command_completion"
     '';
@@ -112,8 +117,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (monolithic || enableDaemon || client) libmaxminddb
   # gettext runtime for NLS; on glibc libintl is part of libc
   ++ lib.optional (!stdenv.hostPlatform.isGnu) libintl
-  # line editing in the interactive consoles of amulecmd and amuleweb
-  ++ lib.optional (textClient || httpServer) readline
+  # line editing in the interactive consoles of amulecmd and amuleweb;
+  # amuleapi shares ExternalConnector.cpp with them and links it too
+  ++ lib.optional (textClient || httpServer || apiServer) readline
   ++ lib.optional client libx11;
 
   cmakeFlags = [
@@ -122,6 +128,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_REMOTEGUI" client)
     (lib.cmakeBool "BUILD_AMULECMD" textClient)
     (lib.cmakeBool "BUILD_WEBSERVER" httpServer)
+    (lib.cmakeBool "BUILD_AMULEAPI" apiServer)
+    (lib.cmakeBool "ENABLE_VERSION_CHECK" false)
     # with strictDeps FindwxWidgets cannot find wx-config in PATH
     # the script runs on the build machine even when wxwidgets is a host dependency
     (lib.cmakeFeature "wxWidgets_CONFIG_EXECUTABLE" (
