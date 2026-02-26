From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Thu, 26 Feb 2026 02:41:01 +0000
Message-ID: <492341.rc2856585876@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.637483dc3922@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.637483dc3922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2856585876
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -91,7 +93,16 @@ python.pkgs.buildPythonApplication rec {
>      substituteInPlace pyproject.toml \
>        --replace-fail "get-mac" "getmac"
>  
> -    rm -rv music_assistant/providers/spotify/bin
> +    rm -rv \
> +      music_assistant/providers/airplay/bin/{cliap2-*,cliraop-*} \
> +      music_assistant/providers/airplay_receiver/bin/{build_binaries.sh,shairport-sync-*} \
> +      music_assistant/providers/spotify/bin

Why so selective? Why don't we yeet all bin directories?
