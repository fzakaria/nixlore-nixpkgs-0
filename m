From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Wed, 30 Sep 2026 11:31:37 +0000
Message-ID: <564869.rc4144078936@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4144078936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -139,6 +159,13 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
>        music_assistant/providers/spotify/bin/librespot-*
>  
> +    # Copy the bundled provider credentials extracted from the official release wheel, as
> +    # they are missing from the source tarball (see the appSecrets fetch above).
> +    ${lib.optionalString includeAppSecrets ''
> +      install -Dm644 "${finalAttrs.appSecrets}/music_assistant/helpers/app_secrets.json" music_assistant/helpers/app_secrets.json
> +      test -f music_assistant/helpers/app_secrets.json
> +    ''}

```suggestion
  '' + lib.optionalString includeAppSecrets ''
      install -Dm644 "${finalAttrs.appSecrets}/music_assistant/helpers/app_secrets.json" music_assistant/helpers/app_secrets.json
      test -f music_assistant/helpers/app_secrets.json
  '' + ''
```
