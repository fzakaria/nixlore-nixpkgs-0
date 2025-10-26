From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.scene_presets: Build frontend asset
Date: Sun, 26 Oct 2025 22:53:51 +0000
Message-ID: <455757.rc2464150487@nixpkgs.nixlore.dev>
In-Reply-To: <455757.rc2464124169@nixpkgs.nixlore.dev>
References: <455757@nixpkgs.nixlore.dev> <455757.rc2464124169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455757#discussion_r2464150487
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix b/pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix
> @@ -17,8 +20,30 @@ buildHomeAssistantComponent rec {
> [...]
> +    nodejs
> +    npmHooks.npmConfigHook
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    npm run build

The hook currently doesn't work because we're nuking the build phase in the builder.

Fixed in https://github.com/NixOS/nixpkgs/pull/456026
