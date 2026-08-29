From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Sat, 29 Aug 2026 18:31:08 +0000
Message-ID: <547702.rc3887339643@nixpkgs.nixlore.dev>
In-Reply-To: <547702.patch.7772bcff2610@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.patch.7772bcff2610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3887339643
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -166,8 +166,14 @@ in
> [...]
> +        AmbientCapabilities = [
> +          ""
> +        ]
> +        ++ lib.optionals (lib.elem "airplay" cfg.providers) [ "CAP_NET_BIND_SERVICE" ];
> +        CapabilityBoundingSet = [
> +          ""
> +        ]
> +        ++ lib.optionals (lib.elem "airplay" cfg.providers) [ "CAP_NET_BIND_SERVICE" ];

b5799dfd6bd744528c7391d2084c14c299c4ea88 says

> see https://beta.music-assistant.io/player-support/airplay/#airplay-2-group-synchronization

I skimmed the page and don't see any mention of it wanting to bind to a port < 1024. Can you elaborate on this, please? Wouldn't we also need to extend `cfg.openFirewall` for this?
