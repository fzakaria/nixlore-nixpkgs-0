From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exo: 1.0.67 -> 1.0.68
Date: Sun, 01 Mar 2026 10:06:09 +0000
Message-ID: <494174.rc2868750182@nixpkgs.nixlore.dev>
In-Reply-To: <494174.rc2868624236@nixpkgs.nixlore.dev>
References: <494174@nixpkgs.nixlore.dev> <494174.rc2868624236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494174#discussion_r2868750182
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
> @@ -74,21 +84,8 @@ let
> [...]
> -    src = old.src.override {
> -      rev = "96699e6dadb13b82b28285bb131a0741997d19ae";
> -      tag = null;
> -      hash = "sha256-L1ws8XA8VhR18pRuRGbVal/yEfJaFNW8QzS16C1dFpE=";
> -    };
> -    meta = old.meta // {
> -      changelog = "https://github.com/ml-explore/mlx-lm/releases/tag/v0.30.5";
> +      fetcherVersion = 1;

I didn't know 3 existed. But it seems to behave the same as version 2 on this release:
I clear the hash, build, get the right hash:
```
error: hash mismatch in fixed-output derivation '/nix/store/3q63mg0d7nbvh2jrjk5xvky94j0j3yl9-npm-deps.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-eMmzWwsebwvrpNLqs+4iyiPsDFvwRlk+LaiKQ0SZmt8=
```
put it in, rebuild and instead of having a working build, I get:
```
Executing npmConfigHook
Configuring npm

ERROR: npmDepsHash is out of date

The fetcher version in the arguments to buildNpmPackage (1) is not the same as the one in /nix/store/0p05jpnwhfpil42m02a3rh44h4r6b7hx-npm-deps (3).

To fix the issue:
1. Use `lib.fakeHash` as the npmDepsHash value
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the 'got: sha256-' value back into the npmDepsHash field
```
