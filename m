From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclone-scheme: fix cross compilation
Date: Mon, 03 Nov 2025 23:33:36 +0000
Message-ID: <457318.c3483019260@nixpkgs.nixlore.dev>
In-Reply-To: <457318@nixpkgs.nixlore.dev>
References: <457318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457318#issuecomment-3483019260
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch should work, you can adapt it to the PR.
```diff
diff --git a/pkgs/by-name/cy/cyclone-scheme/package.nix b/pkgs/by-name/cy/cyclone-scheme/package.nix
index 0a47d6ea3c1d..1892d792697b 100644
--- a/pkgs/by-name/cy/cyclone-scheme/package.nix
+++ b/pkgs/by-name/cy/cyclone-scheme/package.nix
@@ -4,11 +4,13 @@
   fetchFromGitHub,
   libck,
   cctools,
+  buildPackages,
 }:
 
 let
   version = "0.36.0";
-  bootstrap = stdenv.mkDerivation {
+  # Bootstrap compiler that needs to run on the build platform
+  mkBootstrap = { stdenv, libck }: stdenv.mkDerivation {
     pname = "cyclone-bootstrap";
     inherit version;
 
@@ -31,6 +33,11 @@ let
       "RANLIB:=$(RANLIB)"
     ];
   };
+
+  # For cross-compilation, build bootstrap with buildPackages
+  bootstrap = if stdenv.buildPlatform != stdenv.hostPlatform
+    then mkBootstrap { stdenv = buildPackages.stdenv; libck = buildPackages.libck; }
+    else mkBootstrap { inherit stdenv libck; };
 in
 stdenv.mkDerivation {
   pname = "cyclone";
@@ -53,8 +60,41 @@ stdenv.mkDerivation {
     "PREFIX=${placeholder "out"}"
     "AR:=$(AR)"
     "RANLIB:=$(RANLIB)"
+  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    # During cross-compilation, use the bootstrap cyclone instead of ./cyclone
+    "CYCLONE=${bootstrap}/bin/cyclone"
   ];
 
+  # During cross compilation, we can't run the built cyclone binary
+  # so we need to use the bootstrap cyclone instead
+  preBuild = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    # Create a symlink to the bootstrap cyclone so Makefile can find it
+    ln -sf ${bootstrap}/bin/cyclone cyclone
+
+    # The Makefile uses $(CYCLONE) variable which we're already setting,
+    # but we need to handle the dependency on the cyclone binary
+    substituteInPlace Makefile \
+      --replace './cyclone' 'cyclone'
+  '';
+
+  # During cross compilation, icyc won't be built so skip installing it
+  installPhase = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    runHook preInstall
+
+    # Install what we can manually
+    install -d $out/bin
+    install -m0755 cyclone $out/bin/
+
+    install -d $out/lib
+    install -m0644 libcyclone.a $out/lib/
+    install -m0644 libcyclonebn.a $out/lib/
+
+    install -d $out/include/cyclone
+    install -m0644 include/cyclone/*.h $out/include/cyclone/
+
+    runHook postInstall
+  '';
+
   meta = {
     homepage = "https://justinethier.github.io/cyclone/";
     description = "Brand-new compiler that allows practical application development using R7RS Scheme";
```
