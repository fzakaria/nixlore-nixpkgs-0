From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Mon, 26 Oct 2026 14:27:30 +0000
Message-ID: <578908.rc4378398990@nixpkgs.nixlore.dev>
In-Reply-To: <578908.rc4377973249@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev> <578908.rc4377973249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#discussion_r4378398990
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
> @@ -84,6 +96,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    for test in disjoint_pool_file_prov provider_file_memory provider_file_memory_ipc provider_tracking_fixture_tests; do
> +      substituteInPlace test/$test.cpp \
> +        --replace-fail '"tmp_file"' "\"tmp_file_$test\""
> +    done
> +    for test in jemalloc_coarse_file scalable_coarse_file; do
> +      substituteInPlace test/pools/$test.cpp \
> +        --replace-fail 'ParamsCreate(FILE_PATH,' "ParamsCreate((char *)\"tmp_file_$test\","
> +    done

Oh, I already opened a PR for this
