From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 16:37:27 +0000
Message-ID: <544859.rc3639795063@nixpkgs.nixlore.dev>
In-Reply-To: <544859.patch.f696eba92a91@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.patch.f696eba92a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3639795063
X-GitHub-Login: SuperSandro2000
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

Can't we turn this into a nix condition and skip creating this unit if secretKeyFile is set?
