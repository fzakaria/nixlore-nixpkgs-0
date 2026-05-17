From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: Add squeezelite/slimproto firewall ports
Date: Sun, 17 May 2026 20:27:48 +0000
Message-ID: <521226.rc3255432118@nixpkgs.nixlore.dev>
In-Reply-To: <521226.patch.2f38420d34ff@nixpkgs.nixlore.dev>
References: <521226@nixpkgs.nixlore.dev> <521226.patch.2f38420d34ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521226#discussion_r3255432118
X-GitHub-Login: mweinelt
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

I'm suspicious about the requirement for these two ports.

The documentation reads as if they were on the LMS side, not the mass side. This list only tracks ingress ports for mass, not egress.
