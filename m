From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Wed, 24 Sep 2025 08:19:34 +0000
Message-ID: <445544.rc2374918681@nixpkgs.nixlore.dev>
In-Reply-To: <445544.rc2373681836@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.rc2373681836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2374918681
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1491,164 +1491,194 @@ in
> [...]
> -    };
> +
> +      # This service waits for all certificates to be available
> +      # before reloading nginx configuration.
> +      # sslTargets are added to wantedBy + before
> +      # which allows the acme-order-renew-$cert.service to signify the successful updating
> +      # of certs end-to-end.
> +      nginx-config-reload =

With the current code, yes. There are two scenarios how adding a new certificate (with HTTP-01) would work:

1. `nginx.service` is not yet running or gets restarted too in the same s-t-c run, e.g. because of a binary change of `nginx`.
  Here, we require the `Before`, `WantedBy` on `acme-<name>.service` relationship, as otherwise there might be timing race conditions when `nginx.service` starts faster then `acme-<name>.service`, `nginx.service` will fail because the self-signed certificates are missing
2. `nginx.service` already runs.
  Here, we require some sort of config reload after `acme-<name>` ran because otherwise the virtualHost with the `.well-known/acme-challenge` path doesn't exist. Currently, this is done with the `nginx-config-reload.service`. There is no built-in method to reload some service after the self-signed certificates are created. We could do this, yes, otherwise we require this unit.
