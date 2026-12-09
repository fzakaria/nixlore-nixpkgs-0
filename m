From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: build with openssl
Date: Wed, 09 Dec 2026 11:47:00 +0000
Message-ID: <599247.rc4855963022@nixpkgs.nixlore.dev>
In-Reply-To: <599247.patch.817fd0798a4d@nixpkgs.nixlore.dev>
References: <599247@nixpkgs.nixlore.dev> <599247.patch.817fd0798a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599247#discussion_r4855963022
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
> @@ -43,8 +47,13 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  # Ensure the generated .pc file gets the correct prefix
> -  env.PREFIX = placeholder "out";
> +  env = {
> +    # Ensure the generated .pc file gets the correct prefix
> +    PREFIX = placeholder "out";
> +    # https://github.com/rpm-software-management/rpm-sequoia/blob/8e0b76e1e75c83d7d8e6f38976b0c83b52ebe7ee/tests/symbols.rs#L12-L15
> +    # unit tests by default re-invoke `cargo build`, which ignores nixpkgs custom build flags (such as using openssl instead of nettle backend)
> +    TEST_DONT_BUILD_LIB = true;

This seems like a good change relevant regardless of the nettle->openssl change. Hence I think it should have appeared in a separate commit.
