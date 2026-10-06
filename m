From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: Add option to setup extra domains
Date: Tue, 06 Oct 2026 11:24:55 +0000
Message-ID: <557182.rc4194665720@nixpkgs.nixlore.dev>
In-Reply-To: <557182.patch.e6036eb1a08c@nixpkgs.nixlore.dev>
References: <557182@nixpkgs.nixlore.dev> <557182.patch.e6036eb1a08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557182#discussion_r4194665720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -477,6 +497,14 @@ in
> [...]
> +          (lib.mkIf (cfg.extraDomains != [ ]) {
> +            PAPERLESS_CSRF_TRUSTED_ORIGINS = lib.mkDefault (
> +              lib.concatMapStringsSep "," (d: "https://${d}") cfg.extraDomains
> +            );
> +            PAPERLESS_CORS_ALLOWED_HOSTS = lib.mkDefault (
> +              lib.concatMapStringsSep "," (d: "https://${d}") cfg.extraDomains
> +            );
> +          })

But I would be up to to set those envs in case the nginx gets any serverAliases set as I see it to be kinda hard to figure this out.
