From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 19:17:27 +0000
Message-ID: <574002.rc4304118782@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.b38407baee18@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.b38407baee18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4304118782
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix b/pkgs/development/compilers/swift/by-name/so/sourcekit-lsp/package.nix
> @@ -30,55 +48,54 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  swiftpmDeps = fetchSwiftPMDeps {
> -    inherit (finalAttrs) pname version src;
> -    inherit (swift_sources.sourcekit-lsp.swiftpmDeps) hash;
> +  postPatch =
> +    # Make the build complain loudly when a dependency is not available.
> +    ''
> +      substituteInPlace CMakeLists.txt \
> +        --replace-fail QUIET REQUIRED \

nit: redundant \
