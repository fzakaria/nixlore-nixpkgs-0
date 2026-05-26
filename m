From: "LazyStability" <LazilyStable@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] passage: Add extension passthru
Date: Tue, 26 May 2026 11:32:03 +0000
Message-ID: <524417.patch.a0bcb472f00d@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417/commits/a0bcb472f00d3c0310862a033c8681d3b978b857
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pass/package.nix    | 14 ++++++++------
 pkgs/by-name/pa/passage/package.nix | 13 +++++++++++++
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pa/pass/package.nix b/pkgs/by-name/pa/pass/package.nix
index 9efc93c89390..bf435e5bebe3 100644
--- a/pkgs/by-name/pa/pass/package.nix
+++ b/pkgs/by-name/pa/pass/package.nix
@@ -45,7 +45,8 @@ assert dmenuSupport && waylandSupport -> dmenu-wayland != null && ydotool != nul
 let
   passExtensions = import ./extensions { inherit pkgs; };
 
-  env =
+  env = lib.makeOverridable (
+    { pass }:
     extensions:
     let
       selected = [
@@ -55,7 +56,7 @@ let
       ++ lib.optional tombPluginSupport passExtensions.tomb;
     in
     buildEnv {
-      name = "pass-env";
+      name = "${pass.meta.mainProgram}-env";
       paths = selected;
       nativeBuildInputs = [ makeWrapper ];
       buildInputs = lib.concatMap (x: x.buildInputs) selected;
@@ -73,11 +74,12 @@ let
           fi
         done
 
-        wrapProgram $out/bin/pass \
+        wrapProgram $out/bin/${pass.meta.mainProgram} \
           --set SYSTEM_EXTENSION_DIR "$out/lib/password-store/extensions"
       '';
-      meta.mainProgram = "pass";
-    };
+      meta.mainProgram = pass.meta.mainProgram;
+    }
+  );
 in
 
 stdenv.mkDerivation rec {
@@ -190,7 +192,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     extensions = passExtensions;
-    withExtensions = env;
+    withExtensions = env { pass = pass; };
   };
 
   meta = {
diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
index 290e9630039d..34deffe91484 100644
--- a/pkgs/by-name/pa/passage/package.nix
+++ b/pkgs/by-name/pa/passage/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   replaceVars,
+  pass,
+  passage,
   age,
   unixtools,
   coreutils,
@@ -36,6 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
     ./set-correct-program-name-for-sleep.patch
   ];
+  postPatch = ''
+    # Since we reuse the pass wrapper the extension will also live in its directory not the passage specific one
+    substituteInPlace Makefile \
+      --replace-fail 's:^SYSTEM_EXTENSION_DIR=.*:SYSTEM_EXTENSION_DIR="$(LIBDIR)/passage/extensions":' "" \
+      --replace-fail '"$(DESTDIR)$(LIBDIR)/passage' '"$(DESTDIR)$(LIBDIR)/password-store'
+    substituteInPlace src/password-store.sh \
+      --replace-fail 'SYSTEM_EXTENSION_DIR=""' 'SYSTEM_EXTENSION_DIR="''${SYSTEM_EXTENSION_DIR:-${placeholder "out"}/lib/password-store/extensions}"'
+  '';
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
@@ -67,6 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=$(out)"
     "WITH_ALLCOMP=yes"
   ];
+  passthru = {
+    withExtensions = pass.withExtensions.override { pass = passage; };
+  };
 
   meta = {
     description = "Stores, retrieves, generates, and synchronizes passwords securely";
