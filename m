From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls: 0.1.21 -> 0.1.22-unstable-2025-12-30
Date: Tue, 12 Aug 2025 13:11:27 +0000
Message-ID: <432618.rc2269800802@nixpkgs.nixlore.dev>
In-Reply-To: <432618.patch.c9970bdb9274@nixpkgs.nixlore.dev>
References: <432618@nixpkgs.nixlore.dev> <432618.patch.c9970bdb9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432618#discussion_r2269800802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
> @@ -5,19 +5,22 @@
> [...]
>  }:
> +let
> +  commit = "db21acd3cb24893315dd601484c7d40689589e9a";
> +in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "starpls";
> -  version = "0.1.21";
> +  version = "0.1.22+${lib.strings.substring 0 5 commit}";

This is not how we do this. We would do something like this where we will in the date in iso.

```suggestion
  version = "0.1.22-unstable-2025-12-30";
```
