From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qbittorrent: fix legacy default mode on declarative installs
Date: Sun, 10 May 2026 09:55:04 +0000
Message-ID: <518616.rc3214665388@nixpkgs.nixlore.dev>
In-Reply-To: <518616.patch.1978c5f4f713@nixpkgs.nixlore.dev>
References: <518616@nixpkgs.nixlore.dev> <518616.patch.1978c5f4f713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616#discussion_r3214665388
X-GitHub-Login: undefined-landmark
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

Nice and minimal code change, I like it! The comment is also extensive enough that updates in the future could be done by almost anyone.

As you already mentioned this approach does sidestep default module behavior. Requiring a note in the `serverConfig` option and manual merging. 

Did you try adding a submodule to `serverConfig`? Like so: https://github.com/NixOS/nixpkgs/blob/71d1ed0e8775f58c35b25ccf332d873863caa0cc/nixos/modules/services/torrent/qui.nix#L72 This would also require updating the conditions checking for an empty `serverConfig`. However it align more with typical option usage.
