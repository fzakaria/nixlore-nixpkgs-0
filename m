From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Mon, 16 Mar 2026 21:44:19 +0000
Message-ID: <492341.rc2943135550@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2942415397@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2942415397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2943135550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -87,6 +95,13 @@ in
> [...]
>            lsof
>          ]
> +        ++ lib.optionals (lib.elem "airplay" cfg.providers) [
> +          cliairplay
> +          libraop
> +        ]
> +        ++ lib.optionals (lib.elem "airplay_receiver" cfg.providers) [
> +          shairport-sync

Upstream isn't using airplay 2.
https://github.com/music-assistant/server/blob/dev/music_assistant/providers/airplay_receiver/bin/build_binaries.sh

I suspect that it might not work out of the box with airplay 2 due to the custom config being used https://github.com/music-assistant/server/blob/dev/music_assistant/providers/airplay_receiver/bin/shairport-sync.conf
