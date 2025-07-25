From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: patch out upgrade check and subcommand
Date: Fri, 25 Jul 2025 16:24:56 +0000
Message-ID: <428354.rc2231556282@nixpkgs.nixlore.dev>
In-Reply-To: <428354.rc2231554361@nixpkgs.nixlore.dev>
References: <428354@nixpkgs.nixlore.dev> <428354.rc2231554361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428354#discussion_r2231556282
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -43,9 +43,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    ./tests-replace-hardcoded-paths.patch
> -    ./tests-darwin-differences.patch
> -    ./tests-no-chown.patch
> +    # Patch out the remote upgrade (deno update) check.
> +    # Not a blocker in the build sandbox, since implementation and tests are
> +    # considerately written for no external networking, but removing brings
> +    # in-line with common nixpkgs practice.
> +    ./patches/0000-remove-deno-upgrade-check.patch

Ah sorry I see https://github.com/NixOS/nixpkgs/pull/428242#pullrequestreview-3055286053.
