From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Sat, 18 Apr 2026 13:32:53 +0000
Message-ID: <504293.rc3105232401@nixpkgs.nixlore.dev>
In-Reply-To: <504293.rc3040853517@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.rc3040853517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3105232401
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
> @@ -166,13 +176,41 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional withLua allBeamDeps.luerl
>    ++ lib.optional withRedis allBeamDeps.eredis;
>  
> +  npmDeps =
> +    if npmToolingUsed then

I don’t agree with that style since `withBootstrap` might not be the only long-term flag for if npm tooling is used & this boolean needs to be in 3 locations. I prefer descriptive names that think about the future when XXX & YYY feature is added that also needs npm added than

```nix
{
  preBuild = lib.optionalString (withBootstrap || withXXX || withYYY) "…";
  
  nativeBuildInputs = lib.optionals (withBootstrap || withXXX || withYYY) [ ];
  
  npmDeps = lib.optionalDrvAttr (withBootstrap || withXXX || withYYY) [ ];
}
```

`npmToolingUsed` is easy to extend in the future while being a self-documenting name.
