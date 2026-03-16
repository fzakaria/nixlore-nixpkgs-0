From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Mon, 16 Mar 2026 16:10:21 +0000
Message-ID: <492341.rc2941411925@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2856585876@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2856585876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2941411925
X-GitHub-Login: emilylange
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

I agree with this rationale and the approach of being very selective about this.
