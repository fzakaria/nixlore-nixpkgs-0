From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 19 Jul 2026 11:05:14 +0000
Message-ID: <481112.rc3610425827@nixpkgs.nixlore.dev>
In-Reply-To: <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3610425827
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -103,498 +111,85 @@ assert lib.asserts.assertMsg (
> [...]
> -      name = "gnulib_Add_patch_to_allow_GRUB_w_GCC-15_compile_1_2.patch";
> -      url = "https://git.savannah.gnu.org/cgit/grub.git/patch/?id=ac1512b872af8567b408518a7efa01607a0219ae";
> -      hash = "sha256-deyp6Yatlgv86bYMt7WcWhKg8J6StDPUEy4UPHqJYIc=";
> -    })
> -  ];
> +  patches =
> +    let
> +      grubPatch = commit: "https://cgit.git.savannah.gnu.org/cgit/grub.git/patch/?id=${commit}";

Per https://cgit.git.savannah.gnu.org/cgit/grub.git/commit/?id=14949bbd1f1c6a36404362ee907d32e0bf32d1e2 , the upstream GRUB repo is now https://gitlab.freedesktop.org/gnu-grub/grub so we should grab patches from there.

https://cgit.git.savannah.gnu.org/cgit/grub.git is stale, and doesn't have a patch I mention in another comment thread.
