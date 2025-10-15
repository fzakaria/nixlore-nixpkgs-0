From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-cpp: fix build with fmt 11
Date: Wed, 15 Oct 2025 07:53:37 +0000
Message-ID: <452150.rc2431499446@nixpkgs.nixlore.dev>
In-Reply-To: <452150.patch.6af2f8a95b38@nixpkgs.nixlore.dev>
References: <452150@nixpkgs.nixlore.dev> <452150.patch.6af2f8a95b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452150#discussion_r2431499446
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avro-cpp/package.nix b/pkgs/by-name/av/avro-cpp/package.nix
> @@ -18,8 +19,16 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch2 {
> +      url = "https://github.com/apache/avro/commit/7543169105ff3331c3bc9a13b96e38f2361ad0b9.patch";
> +      hash = "sha256-1bf779becb1c5112745f443b9cc52a7a141181dd1710354b8b1b43415bbc1053";
> +    })
> +    (fetchpatch2 {
> +      url = "https://github.com/apache/avro/commit/dc7bbd086283bb61dfabd8fcdf980d22f30c7a93.patch";
> +      hash = "sha256-a8a4b33872887a632e2e230a2b347f5739c923ff4151a80ee485779dfa8d76aa";
> +    })

Replacing these hashes with proper SRI format makes eval pass for me locally.

However the build doesn't, yet, at least one of these patches doesn't apply.
