From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: expose option for LDAP support
Date: Thu, 12 Feb 2026 11:14:28 +0000
Message-ID: <482356.rc2798281864@nixpkgs.nixlore.dev>
In-Reply-To: <482356.patch.67cdda895552@nixpkgs.nixlore.dev>
References: <482356@nixpkgs.nixlore.dev> <482356.patch.67cdda895552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482356#discussion_r2798281864
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -173,6 +175,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          inherit (finalAttrs) version;
>          package = matrix-tuwunel;
>        };
> +
> +      ldap = matrix-tuwunel.override {
> +        enableLdap = true;

Is this supposed to be in `passthru.tests`?  I think this just makes hydra build the `ldap` version of the package as a test, but doesn't make it available to users.

I think we'd want to make `ldap` a direct child of `passthru` if we wanted to use it as `pkgs.matrix-tuwunel.ldap` somewhere.
