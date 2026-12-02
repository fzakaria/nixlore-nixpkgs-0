From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tola: 0.8.1 -> 0.8.3
Date: Wed, 02 Dec 2026 17:30:25 +0000
Message-ID: <594681.rc4773449550@nixpkgs.nixlore.dev>
In-Reply-To: <594681.rc4730224639@nixpkgs.nixlore.dev>
References: <594681@nixpkgs.nixlore.dev> <594681.rc4730224639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594681#discussion_r4773449550
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
> @@ -26,24 +29,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # require it if we are not on the Darwin platform.
> +  checkFeatures = lib.optional (!stdenv.hostPlatform.isDarwin) "fsevents-tests";
> +
> +  # Skip tests that require network access.
> +  checkFlags = [
> +    "--skip=icon::tests::remote_collection_lock_and_invalidate"
> +    "--skip=resources::tests::resources_drop_inside_async_host"
>    ];

These fail on my machine, when I build Tola, complaining that the system provides no CA certificate.
