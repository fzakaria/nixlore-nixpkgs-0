From: "merura" <merura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.xray: add settingsExtension option for YAML and TOML config support
Date: Wed, 03 Jun 2026 16:40:50 +0000
Message-ID: <449561.rc3350307424@nixpkgs.nixlore.dev>
In-Reply-To: <449561.rc3350033727@nixpkgs.nixlore.dev>
References: <449561@nixpkgs.nixlore.dev> <449561.rc3350033727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449561#discussion_r3350307424
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -68,17 +82,10 @@ with lib;
> [...]
> -            name = "xray.json";
> -            text = builtins.toJSON cfg.settings;
> -            checkPhase = ''
> -              ${cfg.package}/bin/xray -test -config $out
> -            '';
> -          };
> +      extension = cfg.settingsExtension;
> +      serializer = (pkgs.formats.${extension} { }).generate "xray.${extension}";

Okay, I will fix today and rebase the branch

Can you merge pull request later after full review?
