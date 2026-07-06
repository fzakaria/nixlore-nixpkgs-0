From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvm{,Product}: uncurse
Date: Mon, 06 Jul 2026 08:05:32 +0000
Message-ID: <479146.rc3527288955@nixpkgs.nixlore.dev>
In-Reply-To: <479146.patch.140577846e12@nixpkgs.nixlore.dev>
References: <479146@nixpkgs.nixlore.dev> <479146.patch.140577846e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479146#discussion_r3527288955
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
> @@ -7,9 +7,9 @@
>  lib.makeScope pkgs.newScope (
>    self:
>    {
> -    buildGraalvm = self.callPackage ./community-edition/buildGraalvm.nix;
> +    buildGraalvm = self.callPackage ./community-edition/buildGraalvm.nix { };
>  
> -    buildGraalvmProduct = self.callPackage ./community-edition/buildGraalvmProduct.nix;
> +    buildGraalvmProduct = self.callPackage ./community-edition/buildGraalvmProduct.nix { };

wrap the returned inner builders with lib.makeOverridable because the returned derivations lose .override and .overrideDerivation.

On master the return is

```
{ hasOverride = true; hasOverrideAttrs = true; hasOverrideDerivation = true; };
```

after this change

```
{ hasOverride =  false; hasOverrideAttrs = true; hasOverrideDerivation = false; }
```
