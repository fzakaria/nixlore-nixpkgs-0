From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Fri, 08 May 2026 18:48:35 +0000
Message-ID: <441878.rc3210694266@nixpkgs.nixlore.dev>
In-Reply-To: <441878.patch.63b4d66ff5d3@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.patch.63b4d66ff5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r3210694266
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -70,7 +70,7 @@ let
>    # Filter null values from the configuration, so that we can still advertise
>    # optional options in the config attribute.
>    filteredConfig = converge (filterAttrsRecursive (_: v: !elem v [ null ])) (
> -    recursiveUpdate customLovelaceModulesResources (cfg.config or { })
> +    recursiveUpdate (customLovelaceModulesResources // customThemesConfig) (cfg.config or { })

I think we should drop the custom prefix everywhere since there are no official themes.
