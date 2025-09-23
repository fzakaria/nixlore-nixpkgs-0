From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Tue, 23 Sep 2025 23:35:37 +0000
Message-ID: <445544.rc2373681836@nixpkgs.nixlore.dev>
In-Reply-To: <445544.patch.b3a76d495ec7@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.patch.b3a76d495ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2373681836
X-GitHub-Login: ThinkChaos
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

Do we still need this service at all?  
I got this wrong at least once in the past, so I might be missing something!
