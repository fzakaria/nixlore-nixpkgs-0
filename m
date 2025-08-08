From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: allow use with other WM/DE
Date: Fri, 08 Aug 2025 12:25:16 +0000
Message-ID: <428803.rc2262837593@nixpkgs.nixlore.dev>
In-Reply-To: <428803.patch.f4d06754ed08@nixpkgs.nixlore.dev>
References: <428803@nixpkgs.nixlore.dev> <428803.patch.f4d06754ed08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428803#discussion_r2262837593
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -21,6 +22,18 @@ in
> [...]
> +      example = lib.literalExpression ''"${lib.getExe config.programs.hyprland.package}"'';
> +    };
> +
> +    autologinSessionCommand = lib.mkOption {
> +      type = lib.types.str;
> +      default = lib.optionalString cfgCosmic.enable ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-session ${lib.getExe' pkgs.cosmic-session "start-cosmic"}'';
> +      example = lib.literalExpression ''"${lib.getExe config.programs.hyprland.package}"'';
> +    };

Perhaps rename the option to: `autoLogin.defaultSessionCommand`.
