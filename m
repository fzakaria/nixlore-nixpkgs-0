From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Wed, 10 Jun 2026 21:14:00 +0000
Message-ID: <527621.rc3391551340@nixpkgs.nixlore.dev>
In-Reply-To: <527621.patch.4017d57fd9fb@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.patch.4017d57fd9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3391551340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-authentication-service.nix b/nixos/tests/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,54 @@
> [...]
> +          ${pkgs.openssl}/bin/openssl genrsa -out /var/lib/matrix-authentication-service/key_rsa_4096 4096
> +        fi
> +      '';
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("postgresql.service")
> +    machine.wait_for_unit("matrix-authentication-service.service")

```suggestion
    machine.wait_for_unit("matrix-authentication-service.service")
```
that should be a proper dependency
