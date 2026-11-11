From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Wed, 11 Nov 2026 13:51:05 +0000
Message-ID: <578494.rc4538697608@nixpkgs.nixlore.dev>
In-Reply-To: <578494.patch.f07d5a186490@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev> <578494.patch.f07d5a186490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#discussion_r4538697608
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -113,6 +110,15 @@ in
> [...]
>        # P11-Kit trust source.
>        environment.etc."ssl/trust-source".source = "${cacertPackage.p11kit}/etc/ssl/trust-source";
> +
> +      environment.variables = {
> +        NIX_SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
> +      };
> +
> +      systemd.units."service.d/10-SSL_CERT_FILE.conf".text = /* ini */ ''

~~Shouldn't this be done with [`environment.d`](https://www.freedesktop.org/software/systemd/man/latest/environment.d.html)?~~

Nevermind, that's for the user service.
