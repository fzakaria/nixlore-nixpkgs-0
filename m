From: "jordycoding" <jordycoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leantime: init with module at 3.6.2
Date: Tue, 10 Feb 2026 11:12:42 +0000
Message-ID: <487681.rc2787341847@nixpkgs.nixlore.dev>
In-Reply-To: <487681.rc2778049257@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev> <487681.rc2778049257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681#discussion_r2787341847
X-GitHub-Login: jordycoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/leantime.nix b/nixos/modules/services/web-apps/leantime.nix
> @@ -0,0 +1,278 @@
> [...]
> +      }
> +      // optionalAttrs (cfg.environmentFile != null) {
> +        "clear_env" = false;
> +      };
> +      phpEnv = {
> +        # LEAN_SESSION_PASSWORD = $LEAN_SESSION_PASSWORD
> +        LEAN_DB_SOCKET = "/run/mysqld/mysqld.sock";
> +        LEAN_DB_DATABASE = "leantime";

Good point. I've defaulted the port and host to null, and made the socket the default authentication method under the database settings
