From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse, clickhouse-lts: get rid of wrapped compiler usage warning
Date: Sun, 11 Oct 2026 14:31:47 +0000
Message-ID: <569495.rc4241940676@nixpkgs.nixlore.dev>
In-Reply-To: <569495.patch.051d2dea0357@nixpkgs.nixlore.dev>
References: <569495@nixpkgs.nixlore.dev> <569495.patch.051d2dea0357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569495#discussion_r4241940676
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -201,6 +201,9 @@ llvmStdenv.mkDerivation (finalAttrs: {
>  
>    env = {
>      CARGO_HOME = "$PWD/../.cargo/";
> +    # ClickHouse's toolchain files pass an explicit `--target` (e.g. x86_64-linux-gnu) together
> +    # with its bundled sysroot; cc-wrapper would print a warning for every compiler invocation.
> +    NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING = "1";

Upstream has `-DDISABLE_HERMETIC_BUILD=ON` to allow external toolchain (in our case it would come from nixpkgs). Have you explored this venue?
