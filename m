From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Fri, 15 Aug 2025 08:55:41 +0000
Message-ID: <432529.rc2278566483@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2277874944@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2277874944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2278566483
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

to be fair, the primary effect relevant here so far (back-ups, secrets, SSL) would seem to be 'in addition to having input/output, will write to these file paths'?
like i'm not sure that'd already cover further contracts such as reverse proxying, but maybe it'd help scope things for the example in this PR.
