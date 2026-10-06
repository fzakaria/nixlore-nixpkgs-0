From: "kero0" <kbakheat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdl: enable building on darwin
Date: Tue, 06 Oct 2026 21:32:10 +0000
Message-ID: <571060.patch.061b66a0f5ea@nixpkgs.nixlore.dev>
In-Reply-To: <571060@nixpkgs.nixlore.dev>
References: <571060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571060/commits/061b66a0f5ea56fd2a31c3ad25a17ba7685c2b69
X-GitHub-Login: kero0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnbd/package.nix | 15 +++++++++------
 pkgs/by-name/nb/nbdkit/package.nix |  3 +++
 pkgs/by-name/qd/qdl/package.nix    |  2 +-
 3 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libnbd/package.nix b/pkgs/by-name/li/libnbd/package.nix
index ce9602bb72ab..fca697d54722 100644
--- a/pkgs/by-name/li/libnbd/package.nix
+++ b/pkgs/by-name/li/libnbd/package.nix
@@ -7,6 +7,7 @@
   perl,
   buildPythonBindings ? false,
   buildOcamlBindings ? false,
+  disableFuse ? stdenv.hostPlatform.isDarwin,
   ocamlPackages,
   python3,
   libxml2,
@@ -40,19 +41,21 @@ stdenv.mkDerivation rec {
   );
 
   buildInputs = [
-    fuse3
     gnutls
     libxml2
-  ];
+  ]
+  ++ lib.optionals (!disableFuse) [ fuse3 ];
 
   postPatch = lib.optionalString buildOcamlBindings ''
     substituteInPlace ocaml/Makefile.am \
         --replace-fail '$(DESTDIR)$(OCAMLLIB)' '$(out)/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib'
   '';
 
-  configureFlags = lib.optionals buildPythonBindings [
-    "--with-python-installdir=${placeholder "out"}/${python3.sitePackages}"
-  ];
+  configureFlags =
+    lib.optionals buildPythonBindings [
+      "--with-python-installdir=${placeholder "out"}/${python3.sitePackages}"
+    ]
+    ++ lib.optionals disableFuse [ "--disable-fuse" ];
 
   installFlags = [ "bashcompdir=$(out)/share/bash-completion/completions" ];
 
@@ -84,7 +87,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       humancalico
     ];
-    platforms = with lib.platforms; linux;
+    platforms = with lib.platforms; linux ++ darwin;
     broken = buildOcamlBindings && !lib.versionAtLeast ocamlPackages.ocaml.version "4.05";
   };
 }
diff --git a/pkgs/by-name/nb/nbdkit/package.nix b/pkgs/by-name/nb/nbdkit/package.nix
index fd0949b23f95..c8ffcf66223a 100644
--- a/pkgs/by-name/nb/nbdkit/package.nix
+++ b/pkgs/by-name/nb/nbdkit/package.nix
@@ -16,6 +16,7 @@
   lib,
   cdrkit,
   e2fsprogs,
+  useFsync ? stdenv.hostPlatform.isDarwin,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -73,6 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-example4"
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString useFsync "-Dfdatasync=fsync";
+
   installFlags = [ "bashcompdir=$(out)/share/bash-completion/completions" ];
 
   postInstall = ''
diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index 844c4603ffc8..d13940720d1f 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       anas
       numinit
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "qdl";
   };
 })
