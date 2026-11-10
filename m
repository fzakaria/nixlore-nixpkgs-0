From: "spwhitton" <spwhitton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgccjit: Teach the embedded driver where binutils and libc are
Date: Tue, 10 Nov 2026 11:24:32 +0000
Message-ID: <584104.rc4524266048@nixpkgs.nixlore.dev>
In-Reply-To: <584104.rc4497593785@nixpkgs.nixlore.dev>
References: <584104@nixpkgs.nixlore.dev> <584104.rc4497593785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584104#discussion_r4524266048
X-GitHub-Login: spwhitton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -33,6 +33,7 @@
>    langObjC,
>    langObjCpp,
>    langJit,
> +  jitBintools ? null,

- We can't straightforwardly use the regular binutils because we can't refer to that from inside gcc's `default.nix`.  Instead what's available from within gcc's `default.nix` is the bootstrap stage's compiler, which we wouldn't want to bake in to libgccjit, it is 1.3GiB.  Rather than introducing a second binutils, we're just introducing a new way to reference the regular binutils from `all-packages.nix`, AIUI.

On this point my LLM has the following to say which I don't understand with my lack of Nix knowledge, but it seemed short enough to be worth sharing directly with you:

> "Why a new argument name rather than overriding the existing `binutils` argument: gcc only uses `binutils` for one cross-compilation configure flag, so `gcc.cc.override { binutils = binutils; }` would work. But then anyone writing `gcc.cc.override { langJit = true; }` without that line would get the bootstrap wrapper baked in silently. With `jitBintools ? null`, nothing is baked in unless you ask."
