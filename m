From: "Dichgrem" <Dichgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.1.42 -> 0.1.58
Date: Tue, 24 Mar 2026 01:11:02 +0000
Message-ID: <502565.rc2978452875@nixpkgs.nixlore.dev>
In-Reply-To: <502565.rc2975206097@nixpkgs.nixlore.dev>
References: <502565@nixpkgs.nixlore.dev> <502565.rc2975206097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502565#discussion_r2978452875
X-GitHub-Login: Dichgrem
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

Got it, added `__darwinAllowLocalNetworking = true;` back, restored the smoke profile comment, and cleaned up the stale ones.
