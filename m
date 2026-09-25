From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Fri, 25 Sep 2026 08:34:05 +0000
Message-ID: <564869.rc4102721964@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4102721964
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -139,6 +157,11 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>        music_assistant/providers/airplay_receiver/bin/{build_binaries.sh,shairport-sync-*} \
>        music_assistant/providers/spotify/bin/librespot-*
>  
> +    # Copy the bundled provider credentials extracted from the official release wheel, as
> +    # they are missing from the source tarball (see the appSecrets fetch above).
> +    install -Dm644 "${finalAttrs.appSecrets}/music_assistant/helpers/app_secrets.json" music_assistant/helpers/app_secrets.json
> +    test -f music_assistant/helpers/app_secrets.json
> +

I would appreciate if this was a build flag / derivation arg.

Especially if it turns out that these keys are not distributed under the same license, we should make this opt-in.

The NixOS option could just expose this and override the package accordingly.
