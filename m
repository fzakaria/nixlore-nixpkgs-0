From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: fix checkPhase using a writable $CARGO_HOME
Date: Mon, 24 Nov 2025 22:20:00 +0000
Message-ID: <464547.rc2557888595@nixpkgs.nixlore.dev>
In-Reply-To: <464547.r3502441605@nixpkgs.nixlore.dev>
References: <464547@nixpkgs.nixlore.dev> <464547.r3502441605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464547#discussion_r2557888595
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-llvm-cov/package.nix b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
> @@ -61,6 +61,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    LLVM_COV = "${llvm}/bin/llvm-cov";
>    LLVM_PROFDATA = "${llvm}/bin/llvm-profdata";
>  
> +  # `cargo` seems to need to write to $CARGO_HOME in tests
> +  CARGO_HOME = "$NIX_BUILD_TOP/.cargo";

~~Maybe we should base the path on `$PWD` instead~~, see https://github.com/NixOS/nixpkgs/issues/189691.

Edit: Looks like `writableTmpDirAsHomeHook` is a thing we can stick in `nativeBuildInputs` that's designed for working around this kind of thing.
