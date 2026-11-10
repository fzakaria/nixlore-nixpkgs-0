From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Tue, 10 Nov 2026 20:27:57 +0000
Message-ID: <578494.rc4530126674@nixpkgs.nixlore.dev>
In-Reply-To: <578494.patch.f07d5a186490@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev> <578494.patch.f07d5a186490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#discussion_r4530126674
X-GitHub-Login: dotlambda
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

Why do we need this?
