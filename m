From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Sun, 05 Jul 2026 23:21:06 +0000
Message-ID: <501943.rc3525805634@nixpkgs.nixlore.dev>
In-Reply-To: <501943.rc3525206103@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.rc3525206103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3525805634
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -303,10 +367,19 @@ in
> [...]
> +      serviceConfig = {
> +        ExecStart = [ "${setupScript}" ];
> +      }
> +      // lib.optionalAttrs dbIsPostgreSQL {
> +        # PostgreSQL peer authentication requires the system user to match the
> +        # database user. Run as the superuser so we can access all databases.
> +        User = "postgres";
> +        Group = "postgres";

Done.
