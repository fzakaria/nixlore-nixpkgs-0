From: "clakoclast" <clakoclast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oculante: Fix build failure due to transitive dependency `libaom-sys` build failure
Date: Sat, 03 Jan 2026 12:39:46 +0000
Message-ID: <476565.rc2658902823@nixpkgs.nixlore.dev>
In-Reply-To: <476565.rc2658898926@nixpkgs.nixlore.dev>
References: <476565@nixpkgs.nixlore.dev> <476565.rc2658898926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476565#discussion_r2658902823
X-GitHub-Login: clakoclast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
> @@ -67,6 +67,18 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    # The explicit `patchFlags` can also be removed when this patch becomes obsolete.
> +    # <https://github.com/njaard/libavif-rs/issues/122>
> +    ./libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch
> +  ];
> +
> +  patchFlags = [
> +    "-p1"
> +    "--directory=/build/${pname}-${version}-vendor"

Yes, the build still works with this change.
