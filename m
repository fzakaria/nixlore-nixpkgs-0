From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: move to by-name
Date: Sat, 30 May 2026 16:38:16 +0000
Message-ID: <525991.rc3329016366@nixpkgs.nixlore.dev>
In-Reply-To: <525991.rc3329009067@nixpkgs.nixlore.dev>
References: <525991@nixpkgs.nixlore.dev> <525991.rc3329009067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525991#discussion_r3329016366
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zy/zynaddsubfx/package.nix b/pkgs/by-name/zy/zynaddsubfx/package.nix
> @@ -186,6 +186,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru = {
>      inherit mruby-zest;
> +    logo = ./ZynLogo.svg;

```patch
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -193,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
       installedTests = nixosTests.installed-tests.xdg-desktop-portal;
 
       validate-icon = runCommand "test-icon-validation" { } ''
-        ${finalAttrs.finalPackage}/libexec/xdg-desktop-portal-validate-icon --ruleset=desktop --sandbox --path=${../../../by-name/zy/zynaddsubfx/ZynLogo.svg} > "$out"
+        ${finalAttrs.finalPackage}/libexec/xdg-desktop-portal-validate-icon --ruleset=desktop --sandbox --path=${finalAttrs.src}/doc/website/favicon.svg > "$out"
         grep format=svg "$out"
       '';
     };
```

seems to work as well.
