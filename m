From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Wed, 10 Jun 2026 21:13:30 +0000
Message-ID: <527621.rc3391548561@nixpkgs.nixlore.dev>
In-Reply-To: <527621.patch.4017d57fd9fb@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.patch.4017d57fd9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3391548561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-authentication-service.nix b/nixos/tests/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,54 @@
> [...]
> +          echo -n 'dummy-matrix-secret' > /var/lib/matrix-authentication-service/matrix_secret
> +        fi
> +        if [ ! -f /var/lib/matrix-authentication-service/encryption ]; then
> +          echo -n '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef' > /var/lib/matrix-authentication-service/encryption
> +        fi
> +        if [ ! -f /var/lib/matrix-authentication-service/key_rsa_4096 ]; then
> +          ${pkgs.openssl}/bin/openssl genrsa -out /var/lib/matrix-authentication-service/key_rsa_4096 4096
> +        fi

```suggestion
        echo -n 'dummy-matrix-secret' > /var/lib/matrix-authentication-service/matrix_secret
        echo -n '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef' > /var/lib/matrix-authentication-service/encryption
        ${pkgs.openssl}/bin/openssl genrsa -out /var/lib/matrix-authentication-service/key_rsa_4096 4096
```
