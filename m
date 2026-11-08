From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sun, 08 Nov 2026 06:26:41 +0000
Message-ID: <552946.rc4505286818@nixpkgs.nixlore.dev>
In-Reply-To: <552946.rc4502519209@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.rc4502519209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4505286818
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,322 @@
> [...]
> +          name = cfg.settings.database.user;
> +          ensureDBOwnership = true;
> +          ensureClauses.createdb = true;
> +        }
> +      ];
> +    };
> +
> +    systemd.services.jellystat-postgresql-password = lib.mkIf cfg.settings.database.enable {

Decided to look into this. Jellystat was programmed with the assumption that there's a database password, but I believe the new implementation should nicely circumvent that. We just set the password to null (if its not already set) and continue with the socket user auth instead.
