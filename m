From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Sat, 29 Aug 2026 20:54:54 +0000
Message-ID: <547702.rc3887658068@nixpkgs.nixlore.dev>
In-Reply-To: <547702.rc3887339643@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.rc3887339643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3887658068
X-GitHub-Login: SuperSandro2000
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

When I wrote the commit the docs where in this state https://github.com/music-assistant/music-assistant.io/blob/33175c11961beac4c6a27beff6d4cce269f29efe/src/content/docs/player-support/airplay.md#airplay-2-group-synchronization


Locally the port 319 and 320 are still occupied. I'll update the comment.
