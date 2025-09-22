From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] idris2: Split runtime support library to seperate derivation
Date: Mon, 22 Sep 2025 02:21:01 +0000
Message-ID: <445120.patch.f5a33c56af78@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120/commits/f5a33c56af78fd9b403e5f40f9ce31b03b55cb04
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idris2/libidris2_support.nix | 32 ++++++++++++
 pkgs/by-name/id/idris2/package.nix           | 51 ++++++++++++++------
 2 files changed, 69 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/id/idris2/libidris2_support.nix

diff --git a/pkgs/by-name/id/idris2/libidris2_support.nix b/pkgs/by-name/id/idris2/libidris2_support.nix
new file mode 100644
index 000000000000..81d6c10c9cd5
--- /dev/null
+++ b/pkgs/by-name/id/idris2/libidris2_support.nix
@@ -0,0 +1,32 @@
+{
+  stdenv,
+  lib,
+  gmp,
+  src,
+  version,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  inherit version src;
+  pname = "libidris2_support";
+
+  strictDeps = true;
+  buildInputs = [ gmp ];
+
+  enableParallelBuilding = true;
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ]
+  ++ lib.optional stdenv.isDarwin "OS=";
+
+  buildFlags = [ "support" ];
+
+  installTargets = "install-support";
+
+  postInstall = ''
+    mv "$out/idris2-${finalAttrs.version}/lib" "$out/lib"
+    mv "$out/idris2-${finalAttrs.version}/support" "$out/share"
+    rm -rf $out/idris2-${finalAttrs.version}
+  '';
+
+  meta.description = "Runtime library for Idris2";
+})
diff --git a/pkgs/by-name/id/idris2/package.nix b/pkgs/by-name/id/idris2/package.nix
index d2d276683f01..799b3599fd44 100644
--- a/pkgs/by-name/id/idris2/package.nix
+++ b/pkgs/by-name/id/idris2/package.nix
@@ -18,6 +18,19 @@
 # NOTICE: An `idris2WithPackages` is available at: https://github.com/claymager/idris2-pkgs
 
 let
+  version = "0.7.0";
+  src = fetchFromGitHub {
+    owner = "idris-lang";
+    repo = "Idris2";
+    rev = "v${version}";
+    hash = "sha256-VwveX3fZfrxEsytpbOc5Tm6rySpLFhTt5132J6rmrmM=";
+  };
+
+  # Runtime library
+  libidris2_support = callPackage ./libidris2_support.nix { inherit src version; };
+  libsupportLib = lib.makeLibraryPath [ libidris2_support ];
+  libsupportShare = lib.makeSearchPath "share" [ libidris2_support ];
+
   platformChez =
     if (stdenv.system == "x86_64-linux") || (lib.versionAtLeast chez.version "10.0.0") then
       chez
@@ -25,15 +38,8 @@ let
       chez-racket;
 in
 stdenv.mkDerivation (finalAttrs: {
+  inherit version src;
   pname = "idris2";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "idris-lang";
-    repo = "Idris2";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-VwveX3fZfrxEsytpbOc5Tm6rySpLFhTt5132J6rmrmM=";
-  };
 
   strictDeps = true;
   nativeBuildInputs = [
@@ -45,16 +51,23 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     platformChez
     gmp
+    libidris2_support
   ];
 
   enableParallelBuilding = true;
 
-  makeFlags = [ "PREFIX=${placeholder "out"}" ] ++ lib.optional stdenv.hostPlatform.isDarwin "OS=";
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "IDRIS2_SUPPORT_DIR=${libsupportLib}"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "OS=";
 
   # The name of the main executable of pkgs.chez is `scheme`
   buildFlags = [
     "bootstrap"
     "SCHEME=scheme"
+    "IDRIS2_LIBS=${libsupportLib}"
+    "IDRIS2_DATA=${libsupportShare}"
   ];
 
   doCheck = false;
@@ -62,8 +75,15 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     gambit
     nodejs
-  ]; # racket ];
-  checkFlags = [ "INTERACTIVE=" ];
+  ];
+  checkFlags = [
+    "INTERACTIVE="
+    "IDRIS2_DATA=${libsupportShare}"
+    "IDRIS2_LIBS=${libsupportLib}"
+    "TEST_IDRIS2_DATA=${libsupportShare}"
+    "TEST_IDRIS2_LIBS=${libsupportLib}"
+    "TEST_IDRIS2_SUPPORT_DIR=${libsupportLib}"
+  ];
 
   # TODO: Move this into its own derivation, such that this can be changed
   #       without having to recompile idris2 every time.
@@ -105,9 +125,12 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   # Run package tests
-  passthru.tests = callPackage ./tests.nix {
-    idris2 = finalAttrs.finalPackage;
-    idris2Packages = idris2Packages.override { idris2 = finalAttrs.finalPackage; };
+  passthru = {
+    inherit libidris2_support;
+    tests = callPackage ./tests.nix {
+      idris2 = finalAttrs.finalPackage;
+      idris2Packages = idris2Packages.override { idris2 = finalAttrs.finalPackage; };
+    };
   };
 
   meta = {
