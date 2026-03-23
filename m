From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.1.42 -> 0.1.58
Date: Mon, 23 Mar 2026 13:56:37 +0000
Message-ID: <502565.rc2975206097@nixpkgs.nixlore.dev>
In-Reply-To: <502565.patch.3f461ca802a9@nixpkgs.nixlore.dev>
References: <502565@nixpkgs.nixlore.dev> <502565.patch.3f461ca802a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502565#discussion_r2975206097
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -37,16 +37,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      # Building all tests takes too long, and filtering by profile does not solve it.
>      # It also causes flaky results on Darwin in Hydra.
> -    "--test"
> -    "cli_*"
> -
> -    # Prefer the "smoke" profile over "ci" to exclude flaky tests: https://github.com/rvben/rumdl/pull/341
> -    "--profile"
> -    "smoke"

Why are we dropping the smoke profile? Upstream updated it in https://github.com/rvben/rumdl/commit/9da797e26e38a9b2ecdc79aa1b1bc79f0d98420f#diff-3e429424057e0b2a83fafc6e8942f4c05b63f4d977548e51535f8d86be8f9613R27-R116.

According to my test, using only `--lib` runs 4,911 tests in 21 seconds. Adding the smoke profile reduces this to 610 tests in just 1 second. More importantly, the smoke profile stabilizes Hydra by avoiding flaky tests.

Currently, nixpkgs-review fails on Darwin. While we cannot build only tests/cli anymore due to upstream changes, we should still keep the smoke profile to improve stability. If Darwin issues persist, we can disable checkPhase specifically for Darwin later. We should restore the smoke profile before merging.
