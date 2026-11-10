From: "spwhitton" <spwhitton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgccjit: Teach the embedded driver where binutils and libc are
Date: Tue, 10 Nov 2026 11:20:57 +0000
Message-ID: <584104.rc4524236500@nixpkgs.nixlore.dev>
In-Reply-To: <584104.rc4497593785@nixpkgs.nixlore.dev>
References: <584104@nixpkgs.nixlore.dev> <584104.rc4497593785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584104#discussion_r4524236500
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

- I believe that using binutils-unwrapped would break users because the wrapped `ld` adds a Nix-appropriate `-rpath` argument, which ends up in the compiled output files as a `RUNPATH` value.  My LLM thinks that not having that `RUNPATH` may still work for Emacs by chance but it's not an advisable way to use libgccjit.
