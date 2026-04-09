From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Thu, 09 Apr 2026 18:22:07 +0000
Message-ID: <501943.rc3059869494@nixpkgs.nixlore.dev>
In-Reply-To: <501943.rc3053649527@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.rc3053649527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3059869494
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -303,10 +378,19 @@ in
> [...]
> +      }
> +      // lib.optionalAttrs dbIsPostgreSQL {
> +        # PostgreSQL peer authentication requires the system user to match the
> +        # database user. Run as the superuser so we can access all databases.
> +        User = "postgres";
> +        Group = "postgres";
> +      };
>      };

I don't know. Presumably this could be done. But I don't think it really matters one way or another.
