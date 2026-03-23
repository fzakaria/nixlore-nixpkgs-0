From: "Dichgrem" <Dichgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.1.42 -> 0.1.58
Date: Mon, 23 Mar 2026 15:24:30 +0000
Message-ID: <502565.rc2975768221@nixpkgs.nixlore.dev>
In-Reply-To: <502565.rc2975206097@nixpkgs.nixlore.dev>
References: <502565@nixpkgs.nixlore.dev> <502565.rc2975206097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502565#discussion_r2975768221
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

Done. Restored --profile smoke alongside --lib, and moved the cli_* note to the commit message. We may also need to investigate the Darwin failure.
