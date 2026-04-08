From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Wed, 08 Apr 2026 19:17:59 +0000
Message-ID: <501943.rc3053649527@nixpkgs.nixlore.dev>
In-Reply-To: <501943.patch.25fe70567511@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.patch.25fe70567511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3053649527
X-GitHub-Login: ntninja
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

I didn’t fix it either but there is no reason why this cannot just run in `ExecStartPost=` of the main service unit, is there?
