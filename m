From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pgbackrest: add support for repo cipher
Date: Sat, 14 Nov 2026 01:11:58 +0000
Message-ID: <556914.rc4570475455@nixpkgs.nixlore.dev>
In-Reply-To: <556914.patch.4245c5895836@nixpkgs.nixlore.dev>
References: <556914@nixpkgs.nixlore.dev> <556914.patch.4245c5895836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556914#discussion_r4570475455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
> @@ -442,6 +468,37 @@ in
> [...]
> +            Type = "oneshot";
> +            RemainAfterExit = true;
> +          };
> +          script = ''
> +            echo "[global]" > ${secretsFile}.new
> +            ${lib.concatLines (
> +              lib.mapAttrsToList (
> +                option: file: ''printf '%s=%s\n' ${option} "$(cat ${file})" >> ${secretsFile}.new''

Is this exposing the secrets in the command line args?
