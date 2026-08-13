From: "JojOatXGME" <JojOatXGME@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade from NixOS 25.05 to NixOS 25.11+ breaks certificate from ACME module, preventing httpd from starting
Date: Thu, 13 Aug 2026 22:46:39 +0000
Message-ID: <552460.rc3779672013@nixpkgs.nixlore.dev>
In-Reply-To: <552460.patch.3dca03a8cbcb@nixpkgs.nixlore.dev>
References: <552460@nixpkgs.nixlore.dev> <552460.patch.3dca03a8cbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552460#discussion_r3779672013
X-GitHub-Login: JojOatXGME
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -153,6 +153,19 @@ let
> [...]
> +        # CA-issued certificate with a self-signed one until the next successful
> +        # order. A certificate that does not verify against our own self-signing
> +        # CA came from a real CA, so record that success up front.
> +        if [ -e ${lib.escapeShellArg cert}/fullchain.pem ] \
> +          && [ ! -e ${lib.escapeShellArg cert}/acme-success ] \
> +          && ! ${lib.getExe' pkgs.openssl "openssl"} verify -CAfile .minica/cert.pem \
> +               ${lib.escapeShellArg cert}/fullchain.pem >/dev/null 2>&1; then
> +          touch ${lib.escapeShellArg cert}/acme-success

**note ℹ️:** Not sure if the value of this block is high enough to justify its complexity. I am happy to discard the second commit if you would prefer that.
