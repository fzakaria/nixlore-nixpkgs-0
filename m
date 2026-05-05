From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nutpie: skip failing tests
Date: Tue, 05 May 2026 20:49:50 +0000
Message-ID: <516866.rc3191486754@nixpkgs.nixlore.dev>
In-Reply-To: <516866.patch.3e50e5c674a8@nixpkgs.nixlore.dev>
References: <516866@nixpkgs.nixlore.dev> <516866.patch.3e50e5c674a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516866#discussion_r3191486754
X-GitHub-Login: NickCao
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

This is fixed in https://github.com/pymc-devs/nutpie/commit/4910e786308a25fb3d8fb8c7e4509c3562170803?
