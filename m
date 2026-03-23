From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.1.42 -> 0.1.58
Date: Mon, 23 Mar 2026 17:55:26 +0000
Message-ID: <502565.rc2976648935@nixpkgs.nixlore.dev>
In-Reply-To: <502565.rc2975206097@nixpkgs.nixlore.dev>
References: <502565@nixpkgs.nixlore.dev> <502565.rc2975206097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502565#discussion_r2976648935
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

```nix
  # Required for checkPhase
  __darwinAllowLocalNetworking = true;
```


Adding this fixed the build on GHA. This package had it before, so we should restore it for TCP tests on Darwin.
