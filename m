From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qbittorrent: fix legacy default mode on declarative installs
Date: Sun, 10 May 2026 17:23:51 +0000
Message-ID: <518616.rc3215233653@nixpkgs.nixlore.dev>
In-Reply-To: <518616.rc3214665388@nixpkgs.nixlore.dev>
References: <518616@nixpkgs.nixlore.dev> <518616.rc3214665388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616#discussion_r3215233653
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -53,7 +54,17 @@ let
> [...]
> +  # Currently contains only QueueingSystemEnabled. If upstream adds entries,
> +  # this seed needs to be expanded to match.
> +  # Context: https://github.com/NixOS/nixpkgs/issues/516998
> +  legacyDefaultsSeed = {
> +    BitTorrent.Session.QueueingSystemEnabled = false;
> +  };
> +  configFile = pkgs.writeText "qBittorrent.conf" (
> +    gendeepINI (recursiveUpdate legacyDefaultsSeed cfg.serverConfig)

Thanks! I hadn't thought of using a submodule, but it's a good idea. I tested it out and everything is working correctly. The tradeoff seems to be a few more lines of code vs. leaning into the module system + discoverability. I pushed the rewrite, but I'm happy to flip back if you prefer the smaller diff.
