From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Wed, 19 Aug 2026 23:06:06 +0000
Message-ID: <544393.rc3817389482@nixpkgs.nixlore.dev>
In-Reply-To: <544393.rc3817345336@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.rc3817345336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3817389482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +              command = [ "''${lib.getExe config.programs.steam.package}" "steam://open/bigpicture" ];
> +            }
> +          ];
> +          application_scanner = [
> +            {
> +              type = "steam";
> +              library = "$HOME/.local/share/Steam";
> +              command = [ pkgs.steam "-bigpicture" "steam://rungameid/{game_id}" ];

```suggestion
              command = [ "''${lib.getExe config.programs.steam.package}" "steam://open/bigpicture" ];
            }
          ];
          application_scanner = [
            {
              type = "steam";
              library = "$HOME/.local/share/Steam";
              command = [ (lib.getExe config.programs.steam.package) "-bigpicture" "steam://rungameid/{game_id}" ];
```
