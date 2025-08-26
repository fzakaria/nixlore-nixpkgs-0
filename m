From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Tue, 26 Aug 2025 03:20:52 +0000
Message-ID: <436806.rc2299638293@nixpkgs.nixlore.dev>
In-Reply-To: <436806.rc2298535865@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.rc2298535865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2299638293
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +    mv $out/bin/main $out/bin/animdustry
> +    wrapProgram $out/bin/animdustry \
> +      --suffix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          libpulseaudio
> +        ]
> +      }

This works:
```patch
diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
index d29f99626e..d29261524e 100644
--- a/pkgs/by-name/an/animdustry/package.nix
+++ b/pkgs/by-name/an/animdustry/package.nix
@@ -2,13 +2,11 @@
   lib,
   copyDesktopItems,
   makeDesktopItem,
-  makeBinaryWrapper,
+  autoPatchelfHook,
   writeText,
-
   fetchFromGitHub,
   buildNimPackage,
   nim-1_0,
-
   xorg,
   libGL,
   libGLU,
@@ -64,9 +62,8 @@
   ];
   nativeBuildInputs = [
     faupack
-
-    makeWrapper
     copyDesktopItems
+    autoPatchelfHook
   ];
 
   nimFlags = [
@@ -77,16 +74,14 @@
     "-d:NimblePkgVersion=${finalAttrs.version}"
   ];
 
+  runtimeDependencies = [
+    libpulseaudio
+  ];
+
   installPhase = ''
     runHook preInstall
 
     mv $out/bin/main $out/bin/animdustry
-    wrapProgram $out/bin/animdustry \
-      --suffix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libpulseaudio
-        ]
-      }
     install -Dm644 ./assets/icon.png $out/share/icons/hicolor/64x64/apps/animdustry.png
 
     runHook postInstall
```
