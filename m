From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Fri, 31 Oct 2025 21:23:55 +0000
Message-ID: <425872.rc2482712104@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2482712104
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,331 @@
> [...]
> +          To set a database password use DATABASE_PASSWORD
> +          ```
> +          DATABASE_PASSWORD=<pass>
> +          ```
> +        '';
> +      };
> +
> +      secretFiles = mkOption {

Out of curiosity. Why is there both `environmentFile` and `secretFiles`?

I see that you're getting `DATABASE_PASSWORD` from `secretFiles` through the `startupScript` script.

However I managed to start the service only by configuring `environmentFile` and it seemed to work as well.

So for me `secretFiles` just seems a little redundant?
