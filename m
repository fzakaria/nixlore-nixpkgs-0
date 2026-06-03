From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Wed, 03 Jun 2026 10:24:21 +0000
Message-ID: <514575.rc3347687019@nixpkgs.nixlore.dev>
In-Reply-To: <514575.rc3347340028@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.rc3347340028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3347687019
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
> @@ -27,7 +27,10 @@ let
>  
>      sourceRoot = "${src.name}/frontend";
>  
> -    nativeBuildInputs = [ pnpm_10 ];
> +    nativeBuildInputs = [
> +      pnpm_10
> +      nodejs_24
> +    ];

I got it building with just `nodejs-slim` (tested only on linux, please test on darwin if you wish to use it).

diff (after rebasing to master to also use `pnpmBuildHook`)
```diff
diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
index 0864a7449e7e..0b1b99fc3fa5 100644
--- a/pkgs/by-name/fi/filebrowser/package.nix
+++ b/pkgs/by-name/fi/filebrowser/package.nix
@@ -2,10 +2,11 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  buildNpmPackage,
+  stdenvNoCC,
   fetchPnpmDeps,
   pnpmConfigHook,
-  nodejs_24,
+  pnpmBuildHook,
+  nodejs-slim,
   pnpm_10,
   nix-update-script,
   nixosTests,
@@ -21,7 +22,7 @@ let
     hash = "sha256-/X/TztbZDC1hkRL97jkm6Ak8QmKFDMycekLl6NVPS0k=";
   };
 
-  frontend = buildNpmPackage rec {
+  frontend = stdenvNoCC.mkDerivation rec {
     pname = "filebrowser-frontend";
     inherit version src;
 
@@ -29,11 +30,10 @@ let
 
     nativeBuildInputs = [
       pnpm_10
-      nodejs_24
+      pnpmConfigHook
+      pnpmBuildHook
+      nodejs-slim
     ];
-    npmConfigHook = pnpmConfigHook;
-    npmDeps = pnpmDeps;
-    nodejs = nodejs_24;
 
     pnpmDeps = fetchPnpmDeps {
       inherit
```
full filebrowser/package.nix file
```nix
{
  lib,
  fetchFromGitHub,
  buildGoModule,
  stdenvNoCC,
  fetchPnpmDeps,
  pnpmConfigHook,
  pnpmBuildHook,
  nodejs-slim,
  pnpm_10,
  nix-update-script,
  nixosTests,
}:

let
  version = "2.63.5";

  src = fetchFromGitHub {
    owner = "filebrowser";
    repo = "filebrowser";
    rev = "v${version}";
    hash = "sha256-/X/TztbZDC1hkRL97jkm6Ak8QmKFDMycekLl6NVPS0k=";
  };

  frontend = stdenvNoCC.mkDerivation rec {
    pname = "filebrowser-frontend";
    inherit version src;

    sourceRoot = "${src.name}/frontend";

    nativeBuildInputs = [
      pnpm_10
      pnpmConfigHook
      pnpmBuildHook
      nodejs-slim
    ];

    pnpmDeps = fetchPnpmDeps {
      inherit
        pname
        version
        src
        sourceRoot
        ;
      fetcherVersion = 3;
      pnpm = pnpm_10;
      hash = "sha256-UwTA7Eogp2GrvmXDbdfGBTJS3DuOTJ42e6fHlQxSHoA=";
    };

    installPhase = ''
      runHook preInstall

      mkdir $out
      mv dist $out

      runHook postInstall
    '';
  };

in
buildGoModule {
  pname = "filebrowser";
  inherit version src;

  vendorHash = "sha256-ofeQkbvBfCpu2g1CLAwUZAZISyAOz+0smEZRx/koj/8=";

  excludedPackages = [ "tools" ];

  preBuild = ''
    cp -r ${frontend}/dist frontend/
  '';

  ldflags = [
    "-X github.com/filebrowser/filebrowser/v2/version.Version=v${version}"
  ];

  passthru = {
    updateScript = nix-update-script {
      extraArgs = [
        "--subpackage"
        "frontend"
      ];
    };
    inherit frontend;
    tests = {
      inherit (nixosTests) filebrowser;
    };
  };

  meta = {
    description = "Web application for managing files and directories";
    homepage = "https://filebrowser.org";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ oakenshield ];
    mainProgram = "filebrowser";
  };
}
```
