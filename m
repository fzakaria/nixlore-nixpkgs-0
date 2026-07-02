From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 02 Jul 2026 23:44:52 +0000
Message-ID: <527821.rc3516647515@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435533171@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435533171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516647515
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,254 @@
> [...]
> +          Type = "notify";
> +          ExecStart =
> +            let
> +              configPaths =
> +                if cfg.configPaths == null then
> +                  optionalString (cfg.config != { }) "--config-path /etc/iocaine/iocaine.json"
> +                else
> +                  concatStringsSep " " (map (path: "--config-path ${path}") cfg.configPaths);

I don't understand what you mean by that, but right now it will be both the config from `settings` and paths from `extraSettingsPaths`
