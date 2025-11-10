From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Mon, 10 Nov 2025 18:38:47 +0000
Message-ID: <433676.rc2511584443@nixpkgs.nixlore.dev>
In-Reply-To: <433676.rc2511554123@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev> <433676.rc2511554123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#discussion_r2511584443
X-GitHub-Login: vog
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

Yes, we do. This contains the last signed certificate by the ACME provider (e.g. Let's Encrypt), which we'll want to keep for several days if not weeks before the next automatic renewal.

Of course we could also renew the cert on every restart of Nginx, or whenever some cleanup process deletes all of /var/cache, but at least the former would be considered rude towards to ACME service and moreover might trigger rate limiting sooner or later.

So I'm in favor of changing the state_path from `/var/cache/nginx/acme` to `/var/nginx/acme`.
