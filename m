From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpf-linker: 0.9.15 -> 0.10.3
Date: Fri, 29 May 2026 16:06:24 +0000
Message-ID: <495824.rc3325530036@nixpkgs.nixlore.dev>
In-Reply-To: <495824.patch.5c6898b57bbf@nixpkgs.nixlore.dev>
References: <495824@nixpkgs.nixlore.dev> <495824.patch.5c6898b57bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495824#discussion_r3325530036
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpf-linker/package.nix b/pkgs/by-name/bp/bpf-linker/package.nix
> @@ -46,8 +48,5 @@ rustPlatform.buildRustPackage rec {
>        mit
>      ];
>      maintainers = with lib.maintainers; [ nickcao ];
> -    # llvm-sys crate locates llvm by calling llvm-config
> -    # which is not available when cross compiling
> -    broken = stdenv.buildPlatform != stdenv.hostPlatform;

Off-topic FYI for anyone viewing the diff: using `==` and `!=` on platforms is incorrect.\*

We should use `lib.systems.equals` if equality is really what we're checking, however in most cases (including this one) we actually want to know `buildPlatform.canExec hostPlatform` as "calling llvm-config" can only be done when the builder can execute hostPlatform binaries.

_\*It only works correctly when we can short-circuit by reference-equality_
