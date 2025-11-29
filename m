From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autobrr: use AUTOBRR__SESSION_SECRET_FILE
Date: Sat, 29 Nov 2025 17:11:30 +0000
Message-ID: <466312.rc2573101760@nixpkgs.nixlore.dev>
In-Reply-To: <466312.patch.50d1876c2dcc@nixpkgs.nixlore.dev>
References: <466312@nixpkgs.nixlore.dev> <466312.patch.50d1876c2dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466312#discussion_r2573101760
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -74,8 +73,11 @@ in
> [...]
>          LoadCredential = "sessionSecret:${cfg.secretFile}";
> +        Environment = [ "AUTOBRR__SESSION_SECRET_FILE=%d/sessionSecret" ];
>          StateDirectory = "autobrr";
> -        ExecStartPre = "${lib.getExe pkgs.bash} -c '${templaterCmd}'";
> +        preStart = ''
> +          install -D -m 600 -o %u -g %g '${configFile}' '%S/autobrr/config.toml'
> +        '';
>          ExecStart = "${lib.getExe cfg.package} --config %S/autobrr";

`--config ${configFile}`?
