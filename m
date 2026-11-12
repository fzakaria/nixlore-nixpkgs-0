From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Thu, 12 Nov 2026 14:41:43 +0000
Message-ID: <578494.rc4551900990@nixpkgs.nixlore.dev>
In-Reply-To: <578494.patch.f07d5a186490@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev> <578494.patch.f07d5a186490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#discussion_r4551900990
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -113,6 +110,15 @@ in
> [...]
> +
> +      environment.variables = {
> +        NIX_SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
> +      };
> +
> +      systemd.units."service.d/10-SSL_CERT_FILE.conf".text = /* ini */ ''
> +        [Service]
> +        Environment=NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt

After looking at https://github.com/NixOS/nixpkgs/pull/61179, I think it makes even more sense to also set SSL_CERT_FILE here. The NIX_ prefix is just used because its introduced in a nixpkgs patch, not because it should behave any differently.
