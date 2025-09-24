From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Wed, 24 Sep 2025 08:19:13 +0000
Message-ID: <445544.rc2374917078@nixpkgs.nixlore.dev>
In-Reply-To: <445544.rc2373660946@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.rc2373660946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2374917078
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1491,164 +1491,194 @@ in
> [...]
> +      nginx-config-reload =
> +        let
> +          sslServices = map (certName: "acme-${certName}.service") vhostCertNames;
> +          sslOrderRenewServices = map (certName: "acme-order-renew-${certName}.service") vhostCertNames;
> +        in
> +        mkIf (cfg.enableReload || vhostCertNames != [ ]) {
> +          wants = (optionals cfg.enableReload [ "nginx.service" ]);
> +          wantedBy = [ "multi-user.target" ] ++ optionals cfg.enableReload sslServices;

This is actually not recommended by systemd, see https://man7.org/linux/man-pages/man7/systemd.special.7.html.
