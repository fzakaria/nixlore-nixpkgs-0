From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Thu, 20 Aug 2026 16:35:00 +0000
Message-ID: <481112.rc3823479166@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc3731802386@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc3731802386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3823479166
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -103,505 +111,96 @@ assert lib.asserts.assertMsg (
> [...]
> 
>    src = fetchgit {
> -    url = "https://git.savannah.gnu.org/git/grub.git";
> +    url = "https://gitlab.freedesktop.org/gnu-grub/grub.git";
>      tag = "grub-${version}";
> -    hash = "sha256-lathsBb2f7urh8R86ihpTdwo3h1hAHnRiHd5gCLVpBc=";
> +    hash = "sha256-Gkpde5CeJOQ+0p5WGwXZ2P881jxrWkuFw3Fh4lul/so=";
>    };

AFAICT, the release tarball wouldn't work for us, since we need 01_fix_kernel_img_load_offset.patch (discussed in https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3608495574 ) applied before `autoconf`, but the release tarball is provided post-`autoconf`.

By sticking with the VCS repo, we can more easily apply patches from upstream.
