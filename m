From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autobrr: fix incorrect arguments passed to dasel
Date: Thu, 19 Mar 2026 12:25:40 +0000
Message-ID: <501292.rc2959706217@nixpkgs.nixlore.dev>
In-Reply-To: <501292.patch.68b3baf8427d@nixpkgs.nixlore.dev>
References: <501292@nixpkgs.nixlore.dev> <501292.patch.68b3baf8427d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501292#discussion_r2959706217
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -8,8 +8,10 @@
>  let
>    cfg = config.services.autobrr;
>    configFormat = pkgs.formats.toml { };
> -  configTemplate = configFormat.generate "autobrr.toml" cfg.settings;
> -  templaterCmd = ''${lib.getExe pkgs.dasel} put -f '${configTemplate}' -v "$(${config.systemd.package}/bin/systemd-creds cat sessionSecret)" -o %S/autobrr/config.toml "sessionSecret"'';
> +  configTemplate = configFormat.generate "autobrr.toml" (cfg.settings // { sessionSecret = ""; });

We are not overwriting an existing sessionSecret because of the assertion here

https://github.com/NixOS/nixpkgs/blob/a5d350986b6c01f12caac2ba7abe8c8977721567/nixos/modules/services/misc/autobrr.nix#L53-L62
