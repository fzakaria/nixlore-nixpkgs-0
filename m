From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: fix build on non-glibc
Date: Thu, 16 Oct 2025 21:38:52 +0000
Message-ID: <447166.rc2437529510@nixpkgs.nixlore.dev>
In-Reply-To: <447166.patch.78d9efbbe819@nixpkgs.nixlore.dev>
References: <447166@nixpkgs.nixlore.dev> <447166.patch.78d9efbbe819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447166#discussion_r2437529510
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/time/package.nix b/pkgs/by-name/ti/time/package.nix
> @@ -17,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      # fixes cross-compilation to riscv64-linux
>      ./time-1.9-implicit-func-decl-clang.patch
> +    # https://lists.gnu.org/archive/html/bug-time/2025-10/msg00000.html
> +    ./time-1.9-fix-sighandler-prototype-for-c23.patch
>      # fix compilation with gcc15
>      (fetchpatch {

You need to remove the old patch or it won't fix musl build.
