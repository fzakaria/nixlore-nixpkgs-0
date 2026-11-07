From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix timing issues
Date: Sat, 07 Nov 2026 01:37:25 +0000
Message-ID: <583850.rc4499399297@nixpkgs.nixlore.dev>
In-Reply-To: <583850.patch.18fae4b071e6@nixpkgs.nixlore.dev>
References: <583850@nixpkgs.nixlore.dev> <583850.patch.18fae4b071e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583850#discussion_r4499399297
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -70,6 +80,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    '';
> 
> +  # crates/atuin-common/src/secrets.rs sets a `REDACT_BUDGET` of 250ms for release builds
> +  # and 5s (which we increase to 30s above) for debug builds.
> +  # 5s (let alone 250ms) is too short for the tests to pass sometimes, but increasing
> +  # the timeout by patching it for release mode would make some things slower at runtime.
> +  # So we will just build the tests in debug mode.
> +  checkType = "debug";

A bit unfortunate that we need to build it twice + run the tests with a slower build, but I wouldn't alter the timeout value that ends up in the final binary either.
