From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Sun, 30 Aug 2026 21:45:09 +0000
Message-ID: <539076.rc3890621035@nixpkgs.nixlore.dev>
In-Reply-To: <539076.rc3890055342@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.rc3890055342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3890621035
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -575,6 +581,12 @@ let
> [...]
> +          # Guard the migration because lego migrate is not idempotent.
> +          if [ -n "$(find accounts -path '*/keys/*.key' -print -quit)" ]; then
> +            printf 'Y\n' | lego migrate --account-only --path .
> +          fi
> +
>            echo '${domainHash}' > domainhash.txt
>  
>            # Check if a new order is needed

Yes, thanks for catching that. `--force-cert-domains` makes lego renew using exactly the configured domains, so I removed the `domainHash` workaround. I also added a regression test that removes an existing SAN while preserving the remaining IP SAN.
