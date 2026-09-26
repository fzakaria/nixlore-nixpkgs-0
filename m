From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: switch from fetchurl to fetchFromGitHub
Date: Sat, 26 Sep 2026 12:38:58 +0000
Message-ID: <434723.rc4111390965@nixpkgs.nixlore.dev>
In-Reply-To: <434723.rc4111360182@nixpkgs.nixlore.dev>
References: <434723@nixpkgs.nixlore.dev> <434723.rc4111360182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434723#discussion_r4111390965
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shlomif-cmake-modules/package.nix b/pkgs/by-name/sh/shlomif-cmake-modules/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "2fa3e9be1a1df74ad0e10f0264bfa60e1e3a755c";
> +    hash = "sha256-MNGpegbZRwfD8A3VHVNYrDULauLST3Nt18/3Ht6mpZw=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D $src/shlomif-cmake-modules/* -t $out/lib/cmake

It seems to work with the following patch,but no guarantees about correctness:
```diff
diff --git a/pkgs/by-name/fo/fortune/package.nix b/pkgs/by-name/fo/fortune/package.nix
index afb7eb22b6c5..c7ee90a2b63d 100644
--- a/pkgs/by-name/fo/fortune/package.nix
+++ b/pkgs/by-name/fo/fortune/package.nix
@@ -27,9 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/fortune-mod";
 
-  postPatch = ''
-    ln -s ${shlomif-cmake-modules}/lib/cmake/Shlomif_Common.cmake ./cmake/Shlomif_Common.cmake
-  '';
+  strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     cmake
@@ -37,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
       p.PathTiny
       p.AppXMLDocBookBuilder
     ]))
-    rinutils
     libxslt
     docbook-xsl-nons
   ]
@@ -46,10 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
     fortune
   ];
 
-  buildInputs = [ recode ];
+  buildInputs = [
+    recode
+    rinutils
+    shlomif-cmake-modules
+  ];
 
   cmakeFlags = [
     "-DLOCALDIR=${placeholder "out"}/share/fortunes"
+    (lib.cmakeFeature "CMAKE_MODULE_PATH" "${shlomif-cmake-modules}/lib/cmake/Modules")
   ]
   ++ lib.optional (!withOffensive) "-DNO_OFFENSIVE=true";
 
diff --git a/pkgs/by-name/sh/shlomif-cmake-modules/package.nix b/pkgs/by-name/sh/shlomif-cmake-modules/package.nix
index 270ce2db7db1..9730792b57b1 100644
--- a/pkgs/by-name/sh/shlomif-cmake-modules/package.nix
+++ b/pkgs/by-name/sh/shlomif-cmake-modules/package.nix
@@ -22,7 +22,9 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    install -D $src/shlomif-cmake-modules/* -t $out/lib/cmake
+    install -D $src/shlomif-cmake-modules/* -t $out/lib/cmake/Modules
+    substituteInPlace $out/lib/cmake/Modules/Shlomif_Common.cmake \
+      --replace-fail "/usr/share/cmake/Modules" "$out/lib/cmake/Modules"
 
     runHook postInstall
   '';
```
