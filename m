From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pgbackrest: add support for repo cipher
Date: Mon, 07 Dec 2026 11:46:45 +0000
Message-ID: <556914.rc4824827205@nixpkgs.nixlore.dev>
In-Reply-To: <556914.rc4803147349@nixpkgs.nixlore.dev>
References: <556914@nixpkgs.nixlore.dev> <556914.rc4803147349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556914#discussion_r4824827205
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
> @@ -467,6 +493,37 @@ in
> [...]
> +        };
> +
> +        systemd.services.pgbackrest-secrets = {
> +          description = "Repository passphrases for pgBackRest";
> +          wantedBy = [ "multi-user.target" ];
> +          before = [ "postgresql.service" ] ++ lib.mapAttrsToList (name: _: "${name}.service") namedJobs;
> +          serviceConfig = {
> +            Type = "oneshot";

good idea. Done! We are also loading the secrets through `LoadCredential` now instead of direct `cat` on the credential path.
