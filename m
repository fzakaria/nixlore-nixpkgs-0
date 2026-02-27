From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Fri, 27 Feb 2026 12:26:49 +0000
Message-ID: <489526.rc2864103116@nixpkgs.nixlore.dev>
In-Reply-To: <489526.rc2861351593@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev> <489526.rc2861351593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#discussion_r2864103116
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/librusty_v8.nix b/pkgs/by-name/de/deno/librusty_v8.nix
> @@ -1,12 +1,145 @@
> [...]
> +    RUSTFLAGS = "-L${cc.lib}/lib";
> +    LIBCLANG_PATH = lib.makeLibraryPath [ llvmPackages.libclang ];
> +    CLANG_BASE_PATH = symlinkJoin {
> +      name = "librusty_v8-llvm-toolchain";
> +      paths = [
> +        llvmPackages.clang-unwrapped.lib
> +        llvmPackages.clang
> +        llvmPackages.clang-unwrapped

It seems clang-unwrapped is not needed after all. Probably also due to previous different compiler flags.
