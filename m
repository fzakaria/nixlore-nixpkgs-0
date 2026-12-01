From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: use system certificate bundle
Date: Tue, 01 Dec 2026 15:57:11 +0000
Message-ID: <589174.rc4756926223@nixpkgs.nixlore.dev>
In-Reply-To: <589174.patch.20e136c56566@nixpkgs.nixlore.dev>
References: <589174@nixpkgs.nixlore.dev> <589174.patch.20e136c56566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174#discussion_r4756926223
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201155711.hVAvYjKgigSbTJ9vsq8ISH7YWdFB4OOg_i0K7lcPN6Q@z>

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

So the original code _already_ replaced the certificate bundle with the system one. Am I misunderstanding something, or is this just achieving the same thing with a bigger diff?
