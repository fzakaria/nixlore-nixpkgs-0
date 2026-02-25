From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Wed, 25 Feb 2026 06:08:58 +0000
Message-ID: <441878.rc2851052733@nixpkgs.nixlore.dev>
In-Reply-To: <441878.rc2508240601@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.rc2508240601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r2851052733
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -70,7 +70,7 @@ let
>    # Filter null values from the configuration, so that we can still advertise
>    # optional options in the config attribute.
>    filteredConfig = converge (filterAttrsRecursive (_: v: !elem v [ null ])) (
> -    recursiveUpdate customLovelaceModulesResources (cfg.config or { })
> +    recursiveUpdate (customLovelaceModulesResources // customThemesFrontend) (cfg.config or { })

Good catch, the inner merge doesn't need `recursiveUpdate`.
