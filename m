From: "Tau" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redo-apenwarr: refactor
Date: Thu, 31 Jul 2025 18:52:34 +0000
Message-ID: <429919.patch.11219c40587a@nixpkgs.nixlore.dev>
In-Reply-To: <429919@nixpkgs.nixlore.dev>
References: <429919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429919/commits/11219c40587adf5a6d3b99d5bb479fd0d2d4539b
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redo-apenwarr/package.nix | 110 +++++++++++++++++-----
 1 file changed, 87 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/re/redo-apenwarr/package.nix b/pkgs/by-name/re/redo-apenwarr/package.nix
index cffdff90ba64..f71bc3679b80 100644
--- a/pkgs/by-name/re/redo-apenwarr/package.nix
+++ b/pkgs/by-name/re/redo-apenwarr/package.nix
@@ -8,28 +8,63 @@
   perl,
   installShellFiles,
   gnumake42,
+  fetchpatch,
+  pkg-config,
+  gtk2,
+  libpng,
+  texliveSmall,
+  openssl,
+  ghostscript,
+  rWrapper,
+  rPackages,
+  cpio,
+  debootstrap,
+  libeatmydata,
+  fakeroot,
+  fakechroot,
   doCheck ? true,
 }:
-stdenv.mkDerivation rec {
-
+let
+  allOrNothing = func: list: lib.optionals (lib.all func list) list;
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "redo-apenwarr";
   version = "0.42d";
 
-  src = fetchFromGitHub rec {
+  src = fetchFromGitHub {
     owner = "apenwarr";
     repo = "redo";
-    rev = "${repo}-${version}";
-    sha256 = "/QIMXpVhVLAIJa3LiOlRKzbUztIWZygkWZUKN4Nrh+M=";
+    tag = "redo-${finalAttrs.version}";
+    hash = "sha256-/QIMXpVhVLAIJa3LiOlRKzbUztIWZygkWZUKN4Nrh+M=";
   };
 
-  postPatch = ''
-
-    patchShebangs minimal/do
+  patches = [
+    (fetchpatch {
+      name = "posix-null-cd.patch";
+      url = "https://github.com/magistau/redo/commit/bbad2ed2892ab942796431c5d087c2854daa10d8.diff";
+      hash = "sha256-o4MVAzcJdAmB1eIcdjK9hZ1/wWfE1/Yf8jXmm8lFTAs=";
+    })
+    (fetchpatch {
+      name = "shebangs.patch";
+      url = "https://github.com/magistau/redo/commit/76214f67e782f9c0bc4926fc053edd1e33992006.diff";
+      hash = "sha256-LNuExO5YDYFP3BxPAH07VAPR3VK6D45rOKF/8XXfA5g=";
+    })
+    (fetchpatch {
+      name = "splitwords.patch";
+      url = "https://github.com/magistau/redo/commit/9e7a0341692340eac758497a9ec4730c6f91d3b9.diff";
+      hash = "sha256-srdMOMuBhZGaFCk+vkJZOOEeGwyxTNg+kpQ3Kan0IGY=";
+    })
+  ];
 
-  ''
-  + lib.optionalString doCheck ''
+  postPatch = lib.optionalString doCheck ''
     unset CC CXX
 
+    substituteInPlace ./do \
+      --replace-fail "/bin/pwd" "${coreutils}/bin/pwd"
+
+    substituteInPlace minimal/do \
+      --replace-fail "/usr/bin/env" "${coreutils}/bin/env"
+
     substituteInPlace minimal/do.test \
       --replace-fail "/bin/pwd" "${coreutils}/bin/pwd"
 
@@ -42,18 +77,48 @@ stdenv.mkDerivation rec {
     substituteInPlace t/110-compile/hello.o.do \
       --replace-fail "/usr/include" "${lib.getDev stdenv.cc.libc}/include"
 
-    substituteInPlace t/200-shell/nonshelltest.do \
-      --replace-fail "/usr/bin/env perl" "${perl}/bin/perl"
-
-    # See https://github.com/apenwarr/redo/pull/47
-    substituteInPlace minimal/do \
-      --replace-fail 'cd "$dodir"' 'cd "''${dodir:-.}"'
+    for recipe in t/200-shell/nonshelltest.do docs/cookbook/container/default.sha256.do; do
+      chmod u+x "$recipe"
+      patchShebangs "$recipe"
+      chmod u-x "$recipe"
+    done
+    patchShebangs docs/cookbook/container/
   '';
 
   inherit doCheck;
-
   checkTarget = "test";
 
+  checkInputs = [
+    gtk2
+    libpng
+    openssl
+  ];
+  # redo shouldn't fail to build jsut because certain tests require dependencies are not available for a platform
+  nativeCheckInputs = [
+    perl
+    pkg-config
+  ]
+  ++ lib.concatMap (allOrNothing (lib.meta.availableOn stdenv.buildPlatform)) [
+    [
+      texliveSmall
+      ghostscript
+      (rWrapper.override {
+        packages = [ rPackages.ggplot2 ];
+      })
+    ]
+    [
+      debootstrap
+      libeatmydata
+    ]
+    [
+      cpio
+    ]
+    [
+      fakeroot
+      fakechroot
+    ]
+  ];
+
   outputs = [
     "out"
     "man"
@@ -65,11 +130,10 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
-    python3
-    (with python3.pkgs; [
-      beautifulsoup4
-      markdown
-    ])
+    (python3.withPackages (ps: [
+      ps.beautifulsoup4
+      ps.markdown
+    ]))
     which
     installShellFiles
     gnumake42 # fails with make 4.4
@@ -89,4 +153,4 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = python3.meta.platforms;
   };
-}
+})
