From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 23 Jul 2026 08:01:59 +0000
Message-ID: <544393.rc3636497478@nixpkgs.nixlore.dev>
In-Reply-To: <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3636497478
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +          application = [
> +            {
> +              title = "Steam";
> +              command = [ "''${lib.getExe pkgs.steam}" "steam://open/bigpicture" ];
> +            }
> +          ];
> +        }
> +      '';

Perhaps add an explicit `application_scanner` entry for Steam library discovery? Not entirely sure what the right command to use here is -- running on an ARM64 platform so launching Steam is a bit involved, but discovery itself is working fine with this:

```suggestion
settings.application_scanner = [{
type = "steam";
library = "$HOME/.local/share/Steam";
command = [pkgs.steam "-bigpicture" "steam://rungameid/{game_id}"];
}];
```
