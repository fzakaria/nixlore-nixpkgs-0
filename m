From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Sun, 09 Nov 2025 18:36:11 +0000
Message-ID: <441878.rc2508242505@nixpkgs.nixlore.dev>
In-Reply-To: <441878.patch.63b4d66ff5d3@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.patch.63b4d66ff5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r2508242505
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -701,6 +742,16 @@ in
>                ln -fns "''${paths[@]}" "${cfg.configDir}/custom_components/"
>              done
>            '';
> +          copyCustomThemes =
> +            if cfg.customThemes != [ ] then
> +              ''
> +                mkdir -p "${cfg.configDir}/themes"
> +                ln -fns ${customThemesDir} "${cfg.configDir}/themes/nixos-themes"

Is it really necessary to support mixing declaratively and otherwise installed themes? We could do ...
