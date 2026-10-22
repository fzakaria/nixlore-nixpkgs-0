From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pizauth: backport platform-verifier support commit and bump webpki
Date: Thu, 22 Oct 2026 09:30:10 +0000
Message-ID: <576950.rc4346696120@nixpkgs.nixlore.dev>
In-Reply-To: <576950.rc4346455897@nixpkgs.nixlore.dev>
References: <576950@nixpkgs.nixlore.dev> <576950.rc4346455897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576950#discussion_r4346696120
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pizauth/package.nix b/pkgs/by-name/pi/pizauth/package.nix
> @@ -18,7 +19,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    # TODO: remove once upstream publishes a new release
> +    (fetchpatch2 {
> +      name = "platform-verifier-support.patch";
> +      url = "https://github.com/ltratt/pizauth/commit/7baf8abd94c66a102ad2a5e587b1e46dcf48ec5c.patch?full_index=1";
> +      # excludes = [ "Cargo.lock" ];
> +      hash = "sha256-/Q96fvfVT85v3/iXVQdGvGrbZPamDg8oEa/3/84Anhw=";
> +    })
> +    ./update-webpki.patch

To clarify, these two patches have different purposes:

- `platform-verifier-support.patch` backports upstream commit `7baf8ab` and can be removed once a new release includes it.
- `update-webpki.patch` updates the bundled `webpki-roots` to remove distrusted root certificates from the binary. It can be removed once upstream either updates `webpki-roots` or drops this dependency entirely.

So, when updating to the next release, we should check both conditions independently rather than automatically dropping both patches.
