From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: use system certificate bundle
Date: Fri, 04 Dec 2026 15:13:33 +0000
Message-ID: <589174.rc4801668851@nixpkgs.nixlore.dev>
In-Reply-To: <589174.rc4756926223@nixpkgs.nixlore.dev>
References: <589174@nixpkgs.nixlore.dev> <589174.rc4756926223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174#discussion_r4801668851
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

That works. Though I think the easier test to write would be one where "curl" (would need to be a `certifi` dependent) *accepts* a snake-oil cert which is added to the test VM's certificate store. That still tests to make sure the global cert store is used but wouldn't depend on `cacert`'s content which could change.

For packages like `curl` it could be better enforced by adding `cacert` to `disallowedReferences`.
