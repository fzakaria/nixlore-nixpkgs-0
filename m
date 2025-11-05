From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/pinned: update
Date: Wed, 05 Nov 2025 15:33:06 +0000
Message-ID: <458791.rc2495087632@nixpkgs.nixlore.dev>
In-Reply-To: <458791.patch.ef3dca70a6da@nixpkgs.nixlore.dev>
References: <458791@nixpkgs.nixlore.dev> <458791.patch.ef3dca70a6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458791#discussion_r2495087632
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -48,8 +48,9 @@ let
>          programs.actionlint.enable = true;
>  
>          programs.biome = {
> -          # FIXME: Disabled temporarily due to https://github.com/numtide/treefmt-nix/pull/430
> -          enable = false;
> +          enable = true;
> +          # Disable settings validation because its inputs are liable to hash mismatch
> +          validate.enable = false;

This should resolve:

> If the biome hashes change won't this break again?

@zowoq
