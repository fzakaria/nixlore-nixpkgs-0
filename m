From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 17:12:17 +0000
Message-ID: <544859.rc3640004899@nixpkgs.nixlore.dev>
In-Reply-To: <544859.rc3639795063@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.rc3639795063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3640004899
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -463,10 +473,53 @@ in
> [...]
> +            RemainAfterExit = true;
> +            User = cfg.user;
> +            Group = config.users.users.${cfg.user}.group;
> +            UMask = "0077";
> +            Slice = "system-paperless.slice";
> +          };
> +          script = ''
> +            if [[ ! -e '${secretKeyFile}' ]]; then

`secretKeyFile` is a constant defined in the top-level let-clause and thus always set, so this would never skip
