From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiberry: 5.7.4 -> 8.1.5
Date: Sun, 19 Apr 2026 08:29:42 +0000
Message-ID: <500194.rc3106504017@nixpkgs.nixlore.dev>
In-Reply-To: <500194.rc3106480560@nixpkgs.nixlore.dev>
References: <500194@nixpkgs.nixlore.dev> <500194.rc3106480560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500194#discussion_r3106504017
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
> @@ -2,95 +2,70 @@
> [...]
> -  # preventing that fallback.
> +  # https://github.com/BlitterStudio/amiberry/wiki/Amiberry-directories
> +  postPatch = ''
> +    substituteInPlace cmake/SourceFiles.cmake \
> +      --replace-fail "\''${CMAKE_INSTALL_FULL_DATADIR}/\''${PROJECT_NAME}" "$out"
> +  '';
> +
>    installPhase = ''

If you don't patch the variable it will point to `$out/share/amiberry/` and the installation procedure installs `controllers data roms whdboot` into this directory.

Just to be clear, I'm suggesting getting rid of `installPhase` entirely, not just reverting it to the previous state:

```diff
diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
index ce8b1cc4655d..fa18697c071b 100644
--- a/pkgs/by-name/am/amiberry/package.nix
+++ b/pkgs/by-name/am/amiberry/package.nix
@@ -54,21 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  # https://github.com/BlitterStudio/amiberry/wiki/Amiberry-directories
-  postPatch = ''
-    substituteInPlace cmake/SourceFiles.cmake \
-      --replace-fail "\''${CMAKE_INSTALL_FULL_DATADIR}/\''${PROJECT_NAME}" "$out"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    cp amiberry $out/bin/
-    cp -r controllers data roms whdboot $out/
-    install -Dm444 data/amiberry.png $out/share/icons/hicolor/256x256/apps/amiberry.png
-    runHook postInstall
-  '';
-
   desktopItems = [
     (makeDesktopItem {
       name = "amiberry";
```
