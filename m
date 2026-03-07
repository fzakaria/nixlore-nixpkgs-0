From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 22:26:27 +0000
Message-ID: <497402.rc2900711230@nixpkgs.nixlore.dev>
In-Reply-To: <497402.rc2900694435@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev> <497402.rc2900694435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#discussion_r2900711230
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
> @@ -94,16 +94,22 @@ builtins.mapAttrs (n: v: testers.invalidateFetcherByDrvHash fetchtorrentWithHash
> [...]
> +  #  backend = "rqbit";
> +  #  inherit (flattened) postFetch;
> +  #};
> +  #magnet-link-rqbit = {
> +  #  inherit (magnet) url;
> +  #  backend = "rqbit";
> +  #  inherit (flattened) postFetch;
> +  #};

It caused CI to fail (see https://github.com/NixOS/nixpkgs/actions/runs/22788501380/job/66110410606) and I couldn't figure out a way around that.
