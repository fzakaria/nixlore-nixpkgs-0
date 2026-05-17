From: "timhourigan" <timhourigan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: Add squeezelite/slimproto firewall ports
Date: Sun, 17 May 2026 21:25:09 +0000
Message-ID: <521226.rc3255511234@nixpkgs.nixlore.dev>
In-Reply-To: <521226.rc3255432118@nixpkgs.nixlore.dev>
References: <521226@nixpkgs.nixlore.dev> <521226.rc3255432118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521226#discussion_r3255511234
X-GitHub-Login: timhourigan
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

The mass provider gives a good description of both ports:

### 9090 Port
`Some slimproto based players require the presence of the telnet CLI to request more information.`

https://github.com/music-assistant/server/blob/85b49a595f2ea4bde98d26c93ebb96498f5bd2fb/music_assistant/providers/squeezelite/__init__.py#L57

### 9000 Port

`Some slimproto based players require the presence of the JSON-RPC API from LMS to request more information. For example to fetch the album cover and other metadata.`

https://github.com/music-assistant/server/blob/85b49a595f2ea4bde98d26c93ebb96498f5bd2fb/music_assistant/providers/squeezelite/__init__.py#L72

That said, mass does allow you to disable both of these ports, by setting them to zero.

So, if it is preferred, I can remove 9000 and 9090 from the PR, and just leave `3483` for the main protocol.
