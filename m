From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2n-tls: run tests, clean up cmake
Date: Sun, 15 Nov 2026 16:18:16 +0000
Message-ID: <584725.rc4579176184@nixpkgs.nixlore.dev>
In-Reply-To: <584725.patch.577d57be6d23@nixpkgs.nixlore.dev>
References: <584725@nixpkgs.nixlore.dev> <584725.patch.577d57be6d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584725#discussion_r4579176184
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
> @@ -18,31 +19,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  doCheck = true;
> +  dontUseNinjaCheck = true;
> +  nativeCheckInputs = [ ctestCheckHook ];
> +  # attempt to access system cert store paths, which doesn't work in the sandbox
> +  disabledTests = [
> +    "s2n_config_test"
> +    "s2n_x509_validator_test"

Could we try keeping these tests enabled by unsetting `NIX_SSL_CERT_FILE` in `preCheck`?

Nixpkgs sets `NIX_SSL_CERT_FILE=/no-cert-file.crt`, and our OpenSSL patch prioritizes it over `SSL_CERT_FILE`. Both `s2n_config_test` and `s2n_x509_validator_test` explicitly override `SSL_CERT_FILE` with their own test certificates, but those overrides may be ignored because `NIX_SSL_CERT_FILE` remains set.

Unsetting `NIX_SSL_CERT_FILE` before running CTest should allow the tests to use their own certificate fixtures without relying on the host's certificate store.

It seems worth testing before disabling both test executables isn't it ? :)
