From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Mon, 13 Apr 2026 18:03:04 +0000
Message-ID: <509346.rc3074878069@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3074878069
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +        };
> +
> +        script = ''
> +          ${loadSecrets}
> +
> +          ${optionalString (usePostgres && cfg.database.createLocally) ''
> +            count=0
> +            timeout=30

The way this is implemented, this is the number of _tries_ rather than a timeout. The difference being, if `pg_isready` takes a non-negligible amount of time, such as when contacting a remote host, this loop could run for _much_ longer than 30 seconds. I'd recommend comparing `timeout="$(date --date='30 seconds' +%s)"` to `"$(date +%s)"` to time out after 30 seconds. Then you won't need `count` either.
