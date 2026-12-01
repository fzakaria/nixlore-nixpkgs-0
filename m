From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: use system certificate bundle
Date: Tue, 01 Dec 2026 16:06:52 +0000
Message-ID: <589174.rc4757060915@nixpkgs.nixlore.dev>
In-Reply-To: <589174.rc4756926223@nixpkgs.nixlore.dev>
References: <589174@nixpkgs.nixlore.dev> <589174.rc4756926223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174#discussion_r4757060915
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certifi/default.nix b/pkgs/development/python-modules/certifi/default.nix
> @@ -19,26 +19,19 @@ buildPythonPackage (finalAttrs: {
> [...]
> -
> +  # Use NIX_SSL_CERT_FILE or the system CA bundle
>    postPatch = ''
> -    # Use our system-wide ca-bundle instead of the bundled one
> -    rm -v "certifi/cacert.pem"
> -    ln -snvf "${cacert}/etc/ssl/certs/ca-bundle.crt" "certifi/cacert.pem"
> +    rm -v certifi/{core.py,cacert.pem}
> +    cp "${./core.py}" "certifi/core.py"

It's making sure we use the cacert that's a part of the running system. This means `nix run some-old-flake#python3Packages.somepkg https://example.com` would use the up-to-date certificates in /etc instead of the out-of-date certificates in the runtime closure.

This ensures future eMudhra-style events don't make nix packages insecure, as the package will always delegate the certificate bundle to the system
