From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Mon, 03 Aug 2026 04:41:13 +0000
Message-ID: <510274.rc3701356051@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3701356051
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,144 +1,146 @@
> [...]
>    testers,
> -  yarnBuildHook,
> -  yarnConfigHook,
> +  fetchPnpmDeps,
> +  pnpm_10,
> +  pnpmConfigHook,
> +  buildNpmPackage,
>  }:

`buildNpmPackage` is unused, and `stash` becomes unused as well if you take my suggestion below. Minor nit: I'd prefer keeping the inputs alphabetically sorted like the old version.
```suggestion
{
  buildGoModule,
  fetchFromGitHub,
  fetchPnpmDeps,
  lib,
  nixosTests,
  nodejs,
  pnpm_10,
  pnpmConfigHook,
  stdenv,
  testers,
}:
```
