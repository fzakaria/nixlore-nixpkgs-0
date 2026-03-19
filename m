From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmtk: fix build with cmake 4
Date: Thu, 19 Mar 2026 14:37:30 +0000
Message-ID: <488619.rc2960517161@nixpkgs.nixlore.dev>
In-Reply-To: <488619.patch.be21f1f1b3c1@nixpkgs.nixlore.dev>
References: <488619@nixpkgs.nixlore.dev> <488619.patch.be21f1f1b3c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488619#discussion_r2960517161
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmtk/package.nix b/pkgs/by-name/cm/cmtk/package.nix
> @@ -38,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [
>      (lib.cmakeFeature "CMAKE_CXX_STANDARD" "14")
> +    # Upstream is abandoned (last release 2016) and uses cmake features

It seems there is a new release for 3.4.0 dated from 2024. The archive format is a bit weird, but one that solved it still does not compile successfully.

If you want to give it a shot:
```patch
diff --git a/pkgs/by-name/cm/cmtk/package.nix b/pkgs/by-name/cm/cmtk/package.nix
index e08d6c1ae33f..7151664c7949 100644
--- a/pkgs/by-name/cm/cmtk/package.nix
+++ b/pkgs/by-name/cm/cmtk/package.nix
@@ -11,19 +11,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cmtk";
-  version = "3.3.2";
+  version = "3.4.0";
 
   src = fetchurl {
     name = "cmtk-source.tar.gz";
-    url = "https://www.nitrc.org/frs/download.php/13188/CMTK-${finalAttrs.version}-Source.tar.gz//?i_agree=1&download_now=1";
-    hash = "sha256-iE164NCOSOypZLLZfZy9RTyrS+YnY9ECqfb4QhlsMS4=";
+    url = "https://www.nitrc.org/frs/download.php/15655/CMTK-${finalAttrs.version}-Source.tar.gz//?i_agree=1&download_now=1";
+    hash = "sha256-FOBfFtv3XmGLeet/wT6phf/I4VjP2aY3Smya8z/MM24=";
   };
 
-  postPatch = ''
-    substituteInPlace apps/vtkxform.cxx --replace-fail \
-      "float xyzFloat[3] = { xyz[0], xyz[1], xyz[2] };" \
-      "float xyzFloat[3] = { (float)xyz[0], (float)xyz[1], (float)xyz[2] };"
+  sourceRoot = "usr/local";
 
+  postPatch = ''
     # EXPORT_LIBRARY_DEPENDENCIES was removed in cmake 4 (CMP0033).
     # Remove the call and related install since cmtk is a standalone tool.
     # https://github.com/NixOS/nixpkgs/issues/445447
```
