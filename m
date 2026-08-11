From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smlnjBootstrap: remove
Date: Tue, 11 Aug 2026 21:41:53 +0000
Message-ID: <551638.patch.f326b8cc2fe5@nixpkgs.nixlore.dev>
In-Reply-To: <551638@nixpkgs.nixlore.dev>
References: <551638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551638/commits/f326b8cc2fe5af9d76c429d25d662d5a2cdb2e02
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was used to workaround an issue that has not been present
for many years.
---
 .../development/compilers/smlnj/bootstrap.nix | 60 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 2 files changed, 62 deletions(-)
 delete mode 100644 pkgs/development/compilers/smlnj/bootstrap.nix

diff --git a/pkgs/development/compilers/smlnj/bootstrap.nix b/pkgs/development/compilers/smlnj/bootstrap.nix
deleted file mode 100644
index ec9db0755fdc..000000000000
--- a/pkgs/development/compilers/smlnj/bootstrap.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-# This derivation should be redundant, now that regular smlnj works on Darwin,
-# and is preserved only for pre-existing direct usage. New use cases should
-# just use the regular smlnj derivation.
-
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cpio,
-  rsync,
-  xar,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "smlnj-bootstrap";
-
-  version = "110.91";
-
-  src = fetchurl {
-    url = "http://smlnj.cs.uchicago.edu/dist/working/${version}/smlnj-x86-${version}.pkg";
-    sha256 = "12jn50h5jz0ac1vzld2mb94p1dyc8h0mk0hip2wj5xqk1dbzwxl4";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    cpio
-    rsync
-  ];
-
-  unpackPhase = ''
-    ${xar}/bin/xar -xf $src
-    cd smlnj.pkg
-  '';
-
-  buildPhase = ''
-    cat Payload | gunzip -dc | cpio -i
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    rsync -av bin/ $out/bin/
-
-    mkdir -p $out/lib
-    rsync -av lib/ $out/lib/
-  '';
-
-  postInstall = ''
-    wrapProgram "$out/bin/sml" --set "SMLNJ_HOME" "$out"
-  '';
-
-  meta = {
-    description = "Compiler for the Standard ML '97 programming language";
-    homepage = "http://www.smlnj.org";
-    license = lib.licenses.free;
-    platforms = lib.platforms.darwin;
-    maintainers = [ lib.maintainers.jwiegley ];
-    mainProgram = "sml";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a741d12181d..7ac21313113a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4106,8 +4106,6 @@ with pkgs;
     coursier = coursier.override { jre = jdk8; };
   };
 
-  # smlnjBootstrap should be redundant, now that smlnj works on Darwin natively
-  smlnjBootstrap = callPackage ../development/compilers/smlnj/bootstrap.nix { };
   smlnj = callPackage ../development/compilers/smlnj { };
 
   squeak = callPackage ../development/compilers/squeak {
