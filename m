From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Fri, 17 Apr 2026 16:39:24 +0000
Message-ID: <509346.rc3101832402@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3101832402
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,407 @@
> [...]
> +        log-4xx = true
> +        log-5xx = true
> +        endif =
> +      '';
> +
> +      # Shell snippet that loads credentials from files at service start so
> +      # that secrets never appear in the Nix store.
> +      loadSecrets = optionalString (usePostgres && cfg.database.passwordFile != null) ''

Since this is only used in a single place, probably better if this is just inlined into the setup service? Also, couldn't you just load `cfg.environmentFile` into the setup service in order to not need the database password file? I think that would be reasonable if it exists, and we can assume there's no need for a db password if it's not supplied.
