From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Tue, 23 Sep 2025 23:07:40 +0000
Message-ID: <445544.rc2373645180@nixpkgs.nixlore.dev>
In-Reply-To: <445544.patch.b3a76d495ec7@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.patch.b3a76d495ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2373645180
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1491,164 +1491,194 @@ in
> [...]
> +          wants = (optionals cfg.enableReload [ "nginx.service" ]);
> +          wantedBy = [ "multi-user.target" ] ++ optionals cfg.enableReload sslServices;
> +          after = optionals cfg.enableReload sslServices;
> +          before = optionals cfg.enableReload sslOrderRenewServices;
> +          # XXX Before the finished targets, after the renew services.
> +          # This service might be needed for HTTP-01 challenges, but we only want to confirm
> +          # certs are updated _after_ config has been reloaded.
> +          #after = sslOrderRenewServices;

This is newly commented, can you delete it update the comment for the new ordering?

IIUC: run after self-signed certs but before ACME process, and again after real certs.
