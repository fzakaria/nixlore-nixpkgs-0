From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 03 Sep 2026 06:38:43 +0000
Message-ID: <535319.rc3921776147@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3921776147
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -63,18 +94,286 @@ in
> [...]
> +                    description = "The path to the database file (only if the type of database is `sqlite`) or path to socket file (only if the type of database is `mysql|pgx`)";
> +                  };
> +                  type = lib.mkOption {
> +                    type = lib.types.enum [
> +                      "sqlite"
> +                      "mysql"
> +                      "pgx"
> +                    ];

Is there a reason  why `postgresql` isn't supported? It is mentioned as an option in https://docs.crowdsec.net/docs/v1.7/configuration/crowdsec_configuration/#type
