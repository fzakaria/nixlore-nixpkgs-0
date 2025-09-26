From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Fri, 26 Sep 2025 17:37:14 +0000
Message-ID: <432529.rc2383041071@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2277874944@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2277874944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2383041071
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
> @@ -63,8 +65,20 @@ let
> [...]
> +              "d '/var/lib/backups/nextcloud' 0750 nextcloud root - -"
> +            ];
> +            services.restic.backups.nextcloud = {
> +              repository = "/var/lib/backups/nextcloud";
> +              passwordFile = toString (pkgs.writeText "password" "password");
> +              initialize = true;
> +
> +              fileBackup.consumer = config.services.nextcloud.fileBackup;

fyi, detnix just saw a [fix merged](https://github.com/DeterminateSystems/nix-src/pull/213) related to infinite recursion, tho it's not clear to me if that has relevance to upstream nix as well. (the code there and the upstream code look somewhat different to me, so not sure it applies.)

edit: this does not seem a magical fix
