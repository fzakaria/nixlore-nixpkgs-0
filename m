From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Mon, 22 Jun 2026 16:59:36 +0000
Message-ID: <533995.rc3454043893@nixpkgs.nixlore.dev>
In-Reply-To: <533995.patch.f03d4697d2b6@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.patch.f03d4697d2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3454043893
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -70,8 +102,25 @@ in
> [...]
> +          freeformType = attrsOf (oneOf [
> +            bool
> +            int
> +            str
> +            (listOf str)
> +          ]);
>            options = {
> +            dataDir = mkOption {

I once got a review that `configDir`/`dataDir` is superfluous: https://github.com/NixOS/nixpkgs/pull/462968#discussion_r2659976893. Not sure what is the current recommended way. Do you think we can do without this?
