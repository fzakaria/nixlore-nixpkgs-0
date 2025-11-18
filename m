From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gjs: enable strictDeps, fix build for doCheck=false
Date: Tue, 18 Nov 2025 06:05:04 +0000
Message-ID: <461666.rc2536434308@nixpkgs.nixlore.dev>
In-Reply-To: <461666.patch.fae492cc905c@nixpkgs.nixlore.dev>
References: <461666@nixpkgs.nixlore.dev> <461666.patch.fae492cc905c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461666#discussion_r2536434308
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
> @@ -95,22 +95,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    propagatedBuildInputs = [
>      glib
>    ];
>  
>    mesonFlags = [
>      "-Dinstalled_test_prefix=${placeholder "installedTests"}"
> +    (lib.mesonBool "skip_gtk_tests" (!finalAttrs.finalPackage.doCheck))

Shouldn't
```suggestion
    (lib.mesonBool "skip_gtk_tests" (!finalAttrs.doCheck))
```
also work with `overrideAttrs`?
