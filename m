From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fetchgit: give `leaveDotGit`, `nonConeMode`, and `sparseCheckout` a default value `null`
Date: Mon, 08 Dec 2025 09:08:22 +0000
Message-ID: <462032.rc2597708213@nixpkgs.nixlore.dev>
In-Reply-To: <462032.patch.ea1e4d73d84b@nixpkgs.nixlore.dev>
References: <462032@nixpkgs.nixlore.dev> <462032.patch.ea1e4d73d84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462032#discussion_r2597708213
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -128,99 +131,103 @@ lib.makeOverridable (
> [...]
> +          ]
> +          ++ lib.optionals fetchLFS [ git-lfs ]
> +          ++ nativeBuildInputs;
> +
> +          inherit outputHash outputHashAlgo;
> +          outputHashMode = "recursive";
> +
> +          sparseCheckout = lib.defaultTo (lib.optional (finalAttrs.rootDir != "") finalAttrs.rootDir) sparseCheckout;

This line is failing treefmt.

I'm not convinced the correct formatting is all that great:

```suggestion
          sparseCheckout = lib.defaultTo (lib.optional (
            finalAttrs.rootDir != ""
          ) finalAttrs.rootDir) sparseCheckout;
```

 but maybe we can do something like:


```suggestion
          sparseCheckout =
            let
              default = lib.optional (finalAttrs.rootDir != "") finalAttrs.rootDir;
            in
            lib.defaultTo default sparseCheckout;
```

instead?
