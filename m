From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2n-tls: run tests, clean up cmake
Date: Sun, 15 Nov 2026 17:05:01 +0000
Message-ID: <584725.rc4579332874@nixpkgs.nixlore.dev>
In-Reply-To: <584725.rc4579176184@nixpkgs.nixlore.dev>
References: <584725@nixpkgs.nixlore.dev> <584725.rc4579176184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584725#discussion_r4579332874
X-GitHub-Login: whispersofthedawn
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

ooh, that works perfectly. thank you so much! i completely misunderstood what was going wrong; i thought it was *unable* to access a certificate store, rather than picking up the wrong one. i very much appreciate your analysis, fixed that up.
