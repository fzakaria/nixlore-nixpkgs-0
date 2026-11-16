From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2n-tls: run tests, clean up cmake
Date: Mon, 16 Nov 2026 00:01:23 +0000
Message-ID: <584725.rc4580848554@nixpkgs.nixlore.dev>
In-Reply-To: <584725.rc4579176184@nixpkgs.nixlore.dev>
References: <584725@nixpkgs.nixlore.dev> <584725.rc4579176184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584725#discussion_r4580848554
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

Thx :)
