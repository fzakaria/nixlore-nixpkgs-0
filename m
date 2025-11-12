From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Wed, 12 Nov 2025 09:09:46 +0000
Message-ID: <433676.rc2517503377@nixpkgs.nixlore.dev>
In-Reply-To: <433676.rc2511554123@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev> <433676.rc2511554123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#discussion_r2517503377
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-acme.nix b/nixos/tests/nginx-acme.nix
> @@ -0,0 +1,120 @@
> [...]
> +      services.nginx = {
> +        enable = true;
> +        additionalModules = [ pkgs.nginxModules.acme ];
> +        resolver.addresses = [ "127.0.0.53:53" ];
> +        appendHttpConfig = ''
> +          acme_issuer default {
> +            uri         https://${nodes.acme.test-support.acme.caDomain}/dir;
> +            state_path  /var/cache/nginx/acme;

To use `/var/lib/nginx/acme`, the nginx service would need to have a StateDirectory configured. Would it be better to customize the nginx module or to simply add `systemd.services.nginx.serviceConfig.StateDirectory = "nginx";` in the nginx-acme test ?
