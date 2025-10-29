From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: migrate to rfc42-style settings
Date: Wed, 29 Oct 2025 07:24:21 +0000
Message-ID: <448955.rc2471974031@nixpkgs.nixlore.dev>
In-Reply-To: <448955.patch.acbeb604ce82@nixpkgs.nixlore.dev>
References: <448955@nixpkgs.nixlore.dev> <448955.patch.acbeb604ce82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448955#discussion_r2471974031
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -6,20 +6,59 @@
> [...]
> +          "domain/shadowutils" = {
> +            id_provider = "proxy";
> +            proxy_lib_name = "files";
> +            auth_provider = "proxy";
> +            proxy_pam_target = "sssd-shadowutils";
> +            proxy_fast_alias = true;
> +          };
> +        };

I believe this is still a breaking change, since both `settings = { }` and `config = ""` by default, meaning you can't just do `services.sssd.enable = true;` anymore without hitting the assertion.

Would it make sense to set these as the `default` instead of `example` here to retain the old behaviour? Setting `config = ...` would overwrite all default config, and it would be the same behaviour here.
