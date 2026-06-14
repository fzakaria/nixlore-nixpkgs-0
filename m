From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: Add squeezelite/slimproto firewall ports
Date: Sun, 14 Jun 2026 18:58:33 +0000
Message-ID: <521226.rc3410061189@nixpkgs.nixlore.dev>
In-Reply-To: <521226.rc3255432118@nixpkgs.nixlore.dev>
References: <521226@nixpkgs.nixlore.dev> <521226.rc3255432118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521226#discussion_r3410061189
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -83,7 +83,18 @@ in
> [...]
> -        ++ lib.optional (lib.elem "snapcast" cfg.providers) 1780;
> +        ++ lib.optional (lib.elem "snapcast" cfg.providers) 1780
> +        ++ lib.optionals (lib.elem "squeezelite" cfg.providers) [
> +          # https://lyrion.org/reference/slimproto-protocol/
> +          3483 # Slimproto control
> +          # https://lyrion.org/reference/cli/using-the-cli/
> +          9000 # Slimproto JSON-RPC
> +          9090 # Slimproto CLI

> The documentation reads as if they were on the LMS side, not the mass side. This list only tracks ingress ports for mass, not egress.

MASS spawns its own LMS server. The documentation at https://www.music-assistant.io/player-support/squeezelite/#known-issues--notes talks about potential port conflicts when another LMS runs on the same host as MASS.

The overall change is fine with me. https://lyrion.org/getting-started/beginners-guide-synology-docker/#configure-the-docker-container and https://github.com/LMS-Community/slimserver-platforms/tree/HEAD/Docker do the same too.

Marking as resolved.
