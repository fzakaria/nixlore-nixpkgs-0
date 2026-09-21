From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: provide cross-compilers in buildGoModule instead of Go
Date: Mon, 21 Sep 2026 19:17:45 +0000
Message-ID: <565065.rc4065553502@nixpkgs.nixlore.dev>
In-Reply-To: <565065.patch.631a590dd1e4@nixpkgs.nixlore.dev>
References: <565065@nixpkgs.nixlore.dev> <565065.patch.631a590dd1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565065#discussion_r4065553502
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -68,6 +70,9 @@ lib.extendMkDerivation {
>  
>        ...
>      }@args:
> +    let
> +      targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
> +    in
>      {

This is a very roundabout way to say this. Just pull from the package set you want to directly, this is equivalent to `pkgsBuildTarget.stdenv.cc`
