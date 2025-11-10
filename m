From: "Doridian" <Doridian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Mon, 10 Nov 2025 18:45:41 +0000
Message-ID: <433676.rc2511604437@nixpkgs.nixlore.dev>
In-Reply-To: <433676.rc2511554123@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev> <433676.rc2511554123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#discussion_r2511604437
X-GitHub-Login: Doridian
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

It also stores the account key, which would mean a new registration on every time it gets wiped, which seems sub-optimal (for rate limit and other reasons, such as the fact that an "account" existing implies some form of persistence is intended here).

And yeah, I also think keeping the certificate around itself is useful, so in case your provider has an outage, your certificate will work as long as it is valid for, allowing for more time to handle such issues.
