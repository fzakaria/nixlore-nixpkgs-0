From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 11:41:55 +0000
Message-ID: <481112.rc2702345794@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc2701905072@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc2701905072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2702345794
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -109,480 +97,19 @@ assert lib.asserts.assertMsg (
> [...]
> -      name = "gnulib_Add_patch_to_allow_GRUB_w_GCC-15_compile_1_2.patch";
> -      url = "https://git.savannah.gnu.org/cgit/grub.git/patch/?id=ac1512b872af8567b408518a7efa01607a0219ae";
> -      hash = "sha256-deyp6Yatlgv86bYMt7WcWhKg8J6StDPUEy4UPHqJYIc=";
> -    })
> +    ./fix-linker.patch
> +
> +    ### This patch may need to be rebased, or is unnecessary in 2.14
> +    # ./add-hidden-menu-entries.patch

I've resolved the merge conflicts.

Hidden menu entries seem to work now.

Example of a hidden menu entry:

```
hiddenentry "kinder bueno mega fun toy surprise" --hotkey="z" {
  halt
}
```
In this example pressing the "Z" key will shut down your machine.
