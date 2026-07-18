From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sat, 18 Jul 2026 14:02:36 +0000
Message-ID: <481112.rc3608495574@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc3596282929@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc3596282929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3608495574
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -103,498 +111,85 @@ assert lib.asserts.assertMsg (
> [...]
> +        hash = "sha256-nFOoIyJqORY3I/mFGB9rcdpsnUcoUwfsQ7F+TQr4Aps=";
> +      })
> +
> +      /*
> +        The commit that we're reverting below breaks the `kernel.img` payload that's generated at runtime.
> +
> +        If we don't do this, we can't install GRUB.
> +      */

It looks like it might be:

* https://savannah.gnu.org/bugs/?67662
* https://www.mail-archive.com/grub-devel@gnu.org/msg42915.html
* https://cgit.git.savannah.gnu.org/cgit/grub.git/commit/?id=1dc2986c7

Please mention those in the comment, and consider applying https://cgit.git.savannah.gnu.org/cgit/grub.git/commit/?id=1dc2986c7 rather than reverting 1a5417f39a0ccefcdd5440f2a67f84d2d2e26960 (since the former conveys that upstream also agree that 1dc2986c7 should be reverted).
