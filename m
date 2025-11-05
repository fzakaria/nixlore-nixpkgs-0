From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: unbreak
Date: Wed, 05 Nov 2025 00:13:26 +0000
Message-ID: <458647.rc2492383487@nixpkgs.nixlore.dev>
In-Reply-To: <458647.patch.e55f84427e73@nixpkgs.nixlore.dev>
References: <458647@nixpkgs.nixlore.dev> <458647.patch.e55f84427e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458647#discussion_r2492383487
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -30,7 +30,14 @@ let
> [...]
>        };
> -      treefmtEval = (import treefmtNixSrc).evalModule pkgs {
> +      # Will be upstreamed shortly
> +      # error: hash mismatch in file downloaded from 'https://biomejs.dev/schemas/2.1.2/schema.json':
> +      patchedTreefmtNixSrc = pkgs.applyPatches {
> +        src = treefmtNixSrc;
> +        name = "unbreak-ci-20251104";
> +        patches = [ ./treefmt-nix-biome-fix.patch ];

You should avoid vendoring patches wherever possible. In this case, you can fetch the commit's patch from https://github.com/numtide/treefmt-nix/pull/430:

https://github.com/numtide/treefmt-nix/commit/b9710a99ace052fdbfb8e3a636ae8cdc64cf8ec9.patch

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
