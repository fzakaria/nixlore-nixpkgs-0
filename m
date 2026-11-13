From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Fri, 13 Nov 2026 18:16:08 +0000
Message-ID: <578494.rc4566973339@nixpkgs.nixlore.dev>
In-Reply-To: <578494.patch.f07d5a186490@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev> <578494.patch.f07d5a186490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#discussion_r4566973339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -110,6 +110,17 @@ in
> [...]
> +        NIX_SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
> +      };
> +
> +      systemd.units."service.d/10-SSL_CERT_FILE.conf".text = /* ini */ ''
> +        [Service]
> +        Environment=SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt
> +        Environment=NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt
> +      '';

ofc there is an option for this: systemd.globalEnvironment
