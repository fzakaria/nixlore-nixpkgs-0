From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: switch from fetchurl to fetchFromGitHub
Date: Sat, 26 Sep 2026 12:25:02 +0000
Message-ID: <434723.rc4111360182@nixpkgs.nixlore.dev>
In-Reply-To: <434723.patch.9bd702cd94f8@nixpkgs.nixlore.dev>
References: <434723@nixpkgs.nixlore.dev> <434723.patch.9bd702cd94f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434723#discussion_r4111360182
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

around line 228 here:

```cmake
MACRO(SHLOMIF_PHYS_COPY_FILE FROM TO)
    FILE (READ "${FROM}" contents)
    FILE (WRITE "${TO}" "${contents}")
ENDMACRO()

# See: https://github.com/shlomif/shlomif-cmake-modules/issues/1
SET (SHLOMIF_SYSTEM_INSTALL_DIR "/usr/share/cmake/Modules" CACHE STRING "cmake sys installation dir")

MACRO(SHLOMIF_COMMON_SETUP private_mod_path)
    SET (private_mod "Shlomif_Common.cmake")
    SET (_dest "${private_mod_path}/${private_mod}")
    IF (NOT EXISTS "${_dest}")
        SHLOMIF_PHYS_COPY_FILE( "${SHLOMIF_SYSTEM_INSTALL_DIR}/${private_mod}" "${_dest}")
    ENDIF ()
ENDMACRO()
```

Soooo this expects FHS, which gloriously breaks. Somehow the `ln -s` works, but the arguably more correct thing (setting cmake module path) explodes:

```diff
diff --git a/pkgs/by-name/fo/fortune/package.nix b/pkgs/by-name/fo/fortune/package.nix
index afb7eb22b6c5..edae9065250f 100644
--- a/pkgs/by-name/fo/fortune/package.nix
+++ b/pkgs/by-name/fo/fortune/package.nix
@@ -27,10 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/fortune-mod";
 
-  postPatch = ''
-    ln -s ${shlomif-cmake-modules}/lib/cmake/Shlomif_Common.cmake ./cmake/Shlomif_Common.cmake
-  '';
-
   nativeBuildInputs = [
     cmake
     (perl.withPackages (p: [
@@ -50,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DLOCALDIR=${placeholder "out"}/share/fortunes"
+    (lib.cmakeFeature "CMAKE_MODULE_PATH" "${shlomif-cmake-modules}/lib/cmake")
   ]
   ++ lib.optional (!withOffensive) "-DNO_OFFENSIVE=true";
 ```

I have no idea as to why, what is going on, and how to fix, but i don't feel confident approving this...
