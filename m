From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Mon, 16 Mar 2026 19:17:52 +0000
Message-ID: <492341.rc2942415397@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.fbe6eb952a65@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.fbe6eb952a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2942415397
X-GitHub-Login: marcusramberg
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

I wonder if the shairport-sync package should be make configurable to allow the user to pick `shairport-sync-airplay2` instead.
