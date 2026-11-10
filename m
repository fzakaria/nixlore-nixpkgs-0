From: "spwhitton" <spwhitton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgccjit: Teach the embedded driver where binutils and libc are
Date: Tue, 10 Nov 2026 11:02:17 +0000
Message-ID: <584104.rc4524073541@nixpkgs.nixlore.dev>
In-Reply-To: <584104.rc4497593785@nixpkgs.nixlore.dev>
References: <584104@nixpkgs.nixlore.dev> <584104.rc4497593785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584104#discussion_r4524073541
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

- libgccjit: 201 → 252 MiB (+51 MiB): binutils-2.46 33.2, gcc-16.2.0-lib 10.3, binutils-lib 2.9, bash 1.8, coreutils 1.7, gmp-with-cxx 0.8, and ~0.5 of small things (attr, acl, expand-response-params, the wrapper script, libgcc).

- Emacs: shrinks by ~280 MiB. The comp.el patch embedded `-B${lib.getBin stdenv.cc.cc}/bin`, i.e. the entire gcc-16.2.0 (280 MiB), plus the bintools wrapper and unwrapped binutils. On the branch, emacs-nox's closure is 698 MiB and contains no gcc; binutils arrives only via libgccjit, which Emacs already had.
