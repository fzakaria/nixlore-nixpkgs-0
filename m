From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Thu, 13 Nov 2025 13:07:38 +0000
Message-ID: <433676.rc2523405156@nixpkgs.nixlore.dev>
In-Reply-To: <433676.rc2521900464@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev> <433676.rc2521900464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#discussion_r2523405156
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-acme.nix b/nixos/tests/nginx-acme.nix
> @@ -0,0 +1,119 @@
> [...]
> +      services.nginx = {
> +        enable = true;
> +        additionalModules = [ pkgs.nginxModules.acme ];
> +        resolver.addresses = [ "127.0.0.53:53" ];
> +        appendHttpConfig = ''
> +          acme_issuer default {
> +            uri         https://${nodes.acme.test-support.acme.caDomain}/dir;
> +            state_path  /var/cache/nginx/acme;

nginx is not booting this way 
```
nginx-pre-start[697]: nginx: [emerg] mkdir() "/var/nginx/acme" failed (2: No such file or directory)``
```
