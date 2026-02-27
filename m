From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Fri, 27 Feb 2026 15:27:45 +0000
Message-ID: <492341.rc2864886967@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2856585876@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2856585876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2864886967
X-GitHub-Login: SuperSandro2000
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

That are all pre compiled binaries for the current release.

```
 ➜ ls music_assistant/providers/*/bin

music_assistant/providers/airplay/bin:
 cliap2-linux-aarch64   cliap2-linux-x86_64   cliap2-macos-arm64   cliap2-macos-x86_64   cliraop-linux-aarch64   cliraop-linux-x86_64   cliraop-macos-arm64

music_assistant/providers/airplay_receiver/bin:
 build_binaries.sh   README.md   shairport-sync-linux-aarch64   shairport-sync-linux-x86_64   shairport-sync-macos-arm64   shairport-sync.conf

music_assistant/providers/apple_music/bin:
 README.md

music_assistant/providers/spotify/bin:
 librespot-linux-aarch64   librespot-linux-x86_64   librespot-macos-arm64
```

With the next release we also get aria, yay 😂 

Since we need to patch the provider to replace the binaries I opted for this to make sure we don't just yet something and then it is broken. The check a few lines after this should make sure no binaries sneak in that sneaked in the past.
