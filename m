From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.scene_presets: Build frontend asset
Date: Sun, 26 Oct 2025 21:45:53 +0000
Message-ID: <455757.rc2464124829@nixpkgs.nixlore.dev>
In-Reply-To: <455757.patch.a390a7ff298d@nixpkgs.nixlore.dev>
References: <455757@nixpkgs.nixlore.dev> <455757.patch.a390a7ff298d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455757#discussion_r2464124829
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix b/pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix
> @@ -17,8 +20,30 @@ buildHomeAssistantComponent rec {
> [...]
> +    runHook postBuild
> +  '';
> +
>    postInstall = ''
> +    # Create custom presets directory to satisfy Python set-up code
>      mkdir -p "$out/custom_components/scene_presets/userdata/custom/assets"
> +
> +    cp custom_components/scene_presets/frontend/scene_presets_panel.js $out/custom_components/scene_presets/frontend/scene_presets_panel.js

That looks redundant now,
