From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Wed, 23 Sep 2026 21:28:25 +0000
Message-ID: <564869.rc4087484727@nixpkgs.nixlore.dev>
In-Reply-To: <564869.patch.342b1af4abce@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev> <564869.patch.342b1af4abce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#discussion_r4087484727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -70,6 +75,25 @@ in
> [...]
> +        systemd.services.music-assistant.environment.MASS_APP_VAR_SPOTIFY_CLIENT_ID = "your-client-id";
> +        ```
> +
> +        or point Music Assistant at a JSON map of app variables via the
> +        `MASS_APP_VARS_FILE` environment variable. See the upstream
> +        `music_assistant/helpers/app_vars.py` module and the corresponding
> +        provider documentation (e.g. <https://www.music-assistant.io/music-providers/spotify/>)
> +        for the supported variables and setup steps.

```suggestion
        To use your own credentials for a provider, set the matching
        `MASS_APP_VAR_*` environment variable, for example:
        ```nix
        systemd.services.music-assistant.environment = {
          MASS_APP_VAR_SPOTIFY_CLIENT_ID = "your-client-id";
        };
        ```
        or point Music Assistant at a JSON map of app variables via the `MASS_APP_VARS_FILE` environment variable.
				See the upstream `music_assistant/helpers/app_vars.py` file and the corresponding
        provider documentation (e.g. <https://www.music-assistant.io/music-providers/spotify/>) for the supported variables and setup steps.
```
