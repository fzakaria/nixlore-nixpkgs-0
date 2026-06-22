From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Mon, 22 Jun 2026 19:23:23 +0000
Message-ID: <533995.rc3454883402@nixpkgs.nixlore.dev>
In-Reply-To: <533995.rc3454043893@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.rc3454043893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3454883402
X-GitHub-Login: connor-grady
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

Oh yeah, I've seen the strategy the comment mentioned in the prowlarr module! That would definitely work here.

But also, looking with fresh eyes again, I think I carried the `dataDir` routing over from #525437 even though it's not a necessity at all anymore. I'll go ahead and drop it completely, which should simplify things a bit.
