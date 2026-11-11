From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flectar-mail: init at 0.1.0-alpha.7
Date: Wed, 11 Nov 2026 04:40:25 +0000
Message-ID: <583789.rc4534067155@nixpkgs.nixlore.dev>
In-Reply-To: <583789.patch.f45996359ceb@nixpkgs.nixlore.dev>
References: <583789@nixpkgs.nixlore.dev> <583789.patch.f45996359ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583789#discussion_r4534067155
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flectar-mail/package.nix b/pkgs/by-name/fl/flectar-mail/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  cargoBuildFlags = [ "--bin=flectar-mail" ];
> +  # Integration tests use the credential backend available only in debug builds.
> +  checkType = "debug";
> +  cargoTestFlags = [ "--package=flectar-mail-core" ];
> +
> +  nativeCheckInputs = [ gnupg ];
> +  preCheck = ''
> +    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt

Not necessary as `cacert` already has setup hook [1]. Move `cacert` into `nativeCheckInputs`.

[1] https://github.com/NixOS/nixpkgs/blob/605335e43913992091c842230f228124f0f3a79c/pkgs/by-name/ca/cacert/setup-hook.sh#L11
