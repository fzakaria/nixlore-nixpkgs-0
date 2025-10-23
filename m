From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 16:59:22 +0000
Message-ID: <454837.rc2456082903@nixpkgs.nixlore.dev>
In-Reply-To: <454837.rc2454856392@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev> <454837.rc2454856392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#discussion_r2456082903
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -149,9 +170,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    postConfigure = ''
>      substituteInPlace src/auto/config.mk \
> -      --replace " -L${stdenv.cc.libc}/lib" "" \
> -      --replace " -L${darwin.libunwind}/lib" "" \
> -      --replace " -L${libiconv}/lib" ""
> +      --replace-warn " -L${stdenv.cc.libc}/lib" "" \
> +      --replace-warn " -L${darwin.libunwind}/lib" "" \
> +      --replace-warn " -L${libiconv}/lib" ""

I basically don’t think these should be an issue at all these days. We do build our own `libiconv`, but I doubt it hurts anything – `stdenv` already propagates it, so it’s almost surely on the linker path even if we substitute this away. `stdenv.cc.libc` and `darwin.libunwind` are stub packages and we link against the system versions of those libraries using the stubs in the SDK. I can’t imagine these can’t just be removed without issue.
