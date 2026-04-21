From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: set meta.{position,license,teams,identifiers.cpeParts}
Date: Tue, 21 Apr 2026 20:54:46 +0000
Message-ID: <512181.rc3120254125@nixpkgs.nixlore.dev>
In-Reply-To: <512181.patch.d6a6df6661ac@nixpkgs.nixlore.dev>
References: <512181@nixpkgs.nixlore.dev> <512181.patch.d6a6df6661ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512181#discussion_r3120254125
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -162,10 +162,15 @@ let
> [...]
>  
> -      meta = {
> -        description = "The default build environment for Unix packages in Nixpkgs";
> -        platforms = lib.platforms.all;
> -      };
> +      meta =
> +        let
> +          pos = builtins.unsafeGetAttrPos "pname" stdenv;

```suggestion
          pos = builtins.unsafeGetAttrPos "name" argsStdenv;
```

If you make this change, you can get something like this from `stdenv.meta.position`:
```
/nix/store/kw59wh8rb65wm34mc38v49cyffsp8xbb-source/pkgs/stdenv/linux/default.nix:704
```
