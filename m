From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: migrate to rfc42-style settings
Date: Wed, 29 Oct 2025 07:28:08 +0000
Message-ID: <448955.rc2471981611@nixpkgs.nixlore.dev>
In-Reply-To: <448955.rc2471974031@nixpkgs.nixlore.dev>
References: <448955@nixpkgs.nixlore.dev> <448955.rc2471974031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448955#discussion_r2471981611
X-GitHub-Login: MarcelCoding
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

The old default configuration is non-functional. Yes the demon starts but there is no benefit for the user.
