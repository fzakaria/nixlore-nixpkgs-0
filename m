From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Thu, 26 Feb 2026 21:38:09 +0000
Message-ID: <489526.rc2861409042@nixpkgs.nixlore.dev>
In-Reply-To: <489526.rc2861351593@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev> <489526.rc2861351593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#discussion_r2861409042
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

No, both are required. The (wrapped) clang is needed so clang finds related tools in the expected folder. The unwrapped clang has tools that are not available in the wrapped clang under bin/.
Edit: the order is chosen so wrapped clang binaries are preferred and unwrapped ones are filled in when not already provided.
Don't ask me what tools are exactly needed, but clang-unwrapped has definitely more tools than (wrapped) clang.
