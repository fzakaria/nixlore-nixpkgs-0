From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_linux:_trivial_builder_clean=E2=80=90ups?=
Date: Thu, 15 Oct 2026 15:37:54 +0000
Message-ID: <571141.rc4285070339@nixpkgs.nixlore.dev>
In-Reply-To: <571141.rc4280917495@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev> <571141.rc4280917495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141#discussion_r4285070339
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
> @@ -382,8 +382,8 @@ lib.makeOverridable (
>        # from a `try-run` call from the Makefile
>        rm -f $dev/lib/modules/${modDirVersion}/build/.[0-9]*.d
>  
> -      # Keep some extra files on some arches (powerpc, aarch64)
> -      for f in arch/powerpc/lib/crtsavres.o arch/arm64/kernel/ftrace-mod.o; do
> +      # Keep an extra file on powerpc
> +      for f in arch/powerpc/lib/crtsavres.o; do

This is an intermediate state - we add more back to the list in the next PR (though it also gets rewritten at the same time). Seems best not to collapse a loop over a list when we know it's going to grow again; otherwise I'd have cleaned this up, possibly in a separate commit.
