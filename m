From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] rPackages.buildRPackage: refactor
Date: Wed, 12 Aug 2026 22:45:58 +0000
Message-ID: <552051.patch.3f79d0dd24af@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/3f79d0dd24af5b12bba64c03c7e6f0c73a490b44
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/r-modules/generic-builder.nix | 56 ++++++++++++-------
 1 file changed, 35 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index cda092362821..d96f280874ab 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -9,21 +9,22 @@
   libiconv,
 }:
 
-{
-  buildInputs ? [ ],
-  requireX ? false,
-  ...
-}@attrs:
+attrs:
 
 stdenv.mkDerivation (
+  finalAttrs:
   {
+    name = "r-${attrs.name or "${attrs.pname}-${attrs.version}"}";
+
+    requireX = false;
+
     buildInputs =
-      buildInputs
+      (attrs.buildInputs or [ ])
       ++ [
         R
         gettext
       ]
-      ++ lib.optionals requireX [
+      ++ lib.optionals finalAttrs.requireX [
         util-linux
         xvfb-run
       ]
@@ -32,10 +33,14 @@ stdenv.mkDerivation (
         libiconv
       ];
 
-    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
-
     enableParallelBuilding = true;
 
+    env = (attrs.env or { }) // {
+      NIX_CFLAGS_COMPILE =
+        (attrs.env.NIX_CFLAGS_COMPILE or "")
+        + lib.optionalString stdenv.hostPlatform.isDarwin " -I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
+    };
+
     configurePhase = ''
       runHook preConfigure
 
@@ -54,16 +59,23 @@ stdenv.mkDerivation (
       runHook postBuild
     '';
 
-    installFlags = if attrs.doCheck or true then [ ] else [ "--no-test-load" ];
+    doCheck = true;
+
+    checkPhase = ''
+      # noop since R CMD INSTALL tests packages
+    '';
 
     rCommand =
-      if requireX then
+      if finalAttrs.requireX then
         # Unfortunately, xvfb-run has a race condition even with -a option, so that
         # we acquire a lock explicitly.
         "flock ${xvfb-run} xvfb-run -a -e xvfb-error R"
       else
         "R";
 
+    installFlags =
+      (attrs.installFlags or [ ]) ++ (if finalAttrs.doCheck then [ ] else [ "--no-test-load" ]);
+
     installPhase = ''
       runHook preInstall
       mkdir -p $out/library
@@ -73,16 +85,18 @@ stdenv.mkDerivation (
 
     postFixup = ''
       if test -e $out/nix-support/propagated-build-inputs; then
-          ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
+        ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
       fi
-    '';
-
-    checkPhase = ''
-      # noop since R CMD INSTALL tests packages
-    '';
-  }
-  // attrs
-  // {
-    name = "r-${attrs.name or "${attrs.pname}-${attrs.version}"}";
+    ''
+    + (attrs.postFixup or "");
   }
+  // (lib.removeAttrs attrs [
+    # list of attrs that have custom logic for combining the default and the passed values
+    # if not listed, the passed value will override the default value
+    "name"
+    "buildInputs"
+    "env"
+    "installFlags"
+    "postFixup"
+  ])
 )
