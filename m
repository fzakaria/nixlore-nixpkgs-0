From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Sat, 20 Jun 2026 20:02:00 +0000
Message-ID: <533027.rc3447424075@nixpkgs.nixlore.dev>
In-Reply-To: <533027.patch.bb8b5148f12c@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev> <533027.patch.bb8b5148f12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#discussion_r3447424075
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncro/package.nix b/pkgs/by-name/nc/ncro/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  env = {
> +    # reqwest (rustls) needs a CA bundle to construct a TLS client, even in
> +    # tests that never make network requests.
> +    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +    # Link nixpkgs c libs, no vendored copies.
> +    OPENSSL_NO_VENDOR = 1;

I feel like this should not be necessary. As per https://lib.rs/crates/openssl, this only has an effect when the `vendored` feature is in use, which I hope it is not. If it is, we should fix that upstream IMO.
