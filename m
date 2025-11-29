From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autobrr: use AUTOBRR__SESSION_SECRET_FILE
Date: Sat, 29 Nov 2025 18:03:11 +0000
Message-ID: <466312.rc2573121427@nixpkgs.nixlore.dev>
In-Reply-To: <466312.rc2573101760@nixpkgs.nixlore.dev>
References: <466312@nixpkgs.nixlore.dev> <466312.rc2573101760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466312#discussion_r2573121427
X-GitHub-Login: undefined-landmark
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

Thanks for the quick review. I tried, but apparently it needs to be a directory: https://github.com/autobrr/autobrr/blob/develop/docs/man/autobrr.1#L26

Although `autobrr --help` says `--config string   path to configuration file` when I run e.g. `autobrr --config /tmp/test.toml` it will return `config read error: "open /tmp/test.toml/config.toml: not a directory"`
