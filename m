From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pizauth: backport platform-verifier support commit and bump webpki
Date: Thu, 22 Oct 2026 09:08:39 +0000
Message-ID: <576950.rc4346500580@nixpkgs.nixlore.dev>
In-Reply-To: <576950.rc4346455897@nixpkgs.nixlore.dev>
References: <576950@nixpkgs.nixlore.dev> <576950.rc4346455897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576950#discussion_r4346500580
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

No, I didn't found it. And as I mentioned in my reply to NickCao, pizauth explicitly uses `platform-verifier` after that commit. I updated `webpki` here just want to ensure that no distrusted roots are included in the binary.

I opened [an issue](https://github.com/ltratt/pizauth/issues/103) to report this problem.
