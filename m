From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch_1_11: drop
Date: Sun, 09 Nov 2025 20:40:21 +0000
Message-ID: <448406.rc2508312892@nixpkgs.nixlore.dev>
In-Reply-To: <448406.patch.8e472c69998d@nixpkgs.nixlore.dev>
References: <448406@nixpkgs.nixlore.dev> <448406.patch.8e472c69998d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448406#discussion_r2508312892
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -182,21 +182,7 @@ in
> [...]
> -
> -    services.meilisearch.package = lib.mkDefault (
> -      if lib.versionAtLeast config.system.stateVersion "25.05" then
> -        pkgs.meilisearch
> -      else
> -        pkgs.meilisearch_1_11
> -    );
> +    services.meilisearch.package = lib.mkDefault pkgs.meilisearch;

Bit late to the party with this review, but this line is redundant and can be removed (the option already defaults to `pkgs.meilisearch`). I'll remove it in a new PR.
