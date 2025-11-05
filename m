From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/pinned: update
Date: Wed, 05 Nov 2025 15:59:31 +0000
Message-ID: <458791.rc2495174138@nixpkgs.nixlore.dev>
In-Reply-To: <458791.rc2495087632@nixpkgs.nixlore.dev>
References: <458791@nixpkgs.nixlore.dev> <458791.rc2495087632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458791#discussion_r2495174138
X-GitHub-Login: philiptaron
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

Based on my reading of the treefmt-nix code, that's not correct. We'd have to vendor `https://biomejs.dev/schemas/2.1.2/schema.json` and set it in `programs.biome.validate.schema` to avoid that.
