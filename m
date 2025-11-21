From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Fri, 21 Nov 2025 11:19:13 +0000
Message-ID: <463720.rc2549432005@nixpkgs.nixlore.dev>
In-Reply-To: <463720.patch.45e3996b16cb@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev> <463720.patch.45e3996b16cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#discussion_r2549432005
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -250,6 +251,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ]
> +    ++ optionals stdenv.targetPlatform.isWasi (
> +      let
> +        wasiSysRoot = runCommand "wasi-sysroot" { } ''
> +          mkdir -p $out/lib
> +          ln -s ${pkgsBuildTarget.targetPackages.stdenv.cc.libc}/lib $out/lib/wasm32-wasip1
> +        '';
> +      in

This is ugly and definitely should not be here, but not sure where to put it. I'm also unsure if `wasmlibc` is actually building `wasm32-wasip1` or another target :/

Related code:
https://github.com/NixOS/nixpkgs/blob/a99e109b4a4b0af18351d1a52dfcc1057b8b1681/pkgs/build-support/build-mozilla-mach/default.nix#L240-L248

Here I had to perform the symlink in the directory because rustc complained there was a symlink in the resulting tarball

(more info in the issue linked to this PR)
