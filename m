From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rayburst: give the bundled Aria2 Next engine a CA bundle
Date: Tue, 24 Nov 2026 23:25:51 +0000
Message-ID: <591623.rc4687940756@nixpkgs.nixlore.dev>
In-Reply-To: <591623.patch.147dcaebf357@nixpkgs.nixlore.dev>
References: <591623@nixpkgs.nixlore.dev> <591623.patch.147dcaebf357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591623#discussion_r4687940756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
> @@ -119,6 +120,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    # which only looks for trust anchors under OPENSSLDIR (/etc/ssl): cert.pem
> +    # plus a hashed certs/ directory. NixOS provides neither, so every HTTPS
> +    # download aborts with "self-signed certificate in certificate chain (19)"
> +    # or "unable to get local issuer certificate (20)". The app spawns this
> +    # same binary as its sidecar, so wrapping it covers the GUI and direct CLI
> +    # use alike.
> +    wrapProgram $out/bin/aria2-next \
> +      --set-default SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt

Why are we not patchelf'ing our own openssl? Or use our aria2?

Also the comment is way to verbose for the problem we solve here.
