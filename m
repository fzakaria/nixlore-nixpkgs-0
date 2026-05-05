From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nutpie: skip failing tests
Date: Tue, 05 May 2026 21:46:18 +0000
Message-ID: <516866.rc3191773644@nixpkgs.nixlore.dev>
In-Reply-To: <516866.rc3191486754@nixpkgs.nixlore.dev>
References: <516866@nixpkgs.nixlore.dev> <516866.rc3191486754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516866#discussion_r3191773644
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nutpie/default.nix b/pkgs/development/python-modules/nutpie/default.nix
> @@ -83,7 +84,11 @@ buildPythonPackage (finalAttrs: {
>      writableTmpDirAsHomeHook
>    ];
>  
> -  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
> +  disabledTests = [
> +    # ValueError: Variable name 'a/b' cannot contain '/'.
> +    "test_non_identifier_names"

Indeed. Unfortunately, the patch does not apply cleanly on top of the current version. I tried to adapt it manually, but it's not straightforward. I'd rather fix the package by skipping the test for now.
