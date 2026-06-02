From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 4.0.2 -> 4.0.4
Date: Tue, 02 Jun 2026 04:06:10 +0000
Message-ID: <467914.c4598625477@nixpkgs.nixlore.dev>
In-Reply-To: <467914@nixpkgs.nixlore.dev>
References: <467914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467914#issuecomment-4598625477
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @magneticflux- Any idea how to fix syslinux? I tried applying some other Arch patches but that didn't help.

@dotlambda Sorry, I'm out of my depth with how `syslinux` and `gnu-efi` are interacting with `setjmp`/`longjmp`. There's some more context here that might help: https://github.com/ncroxon/gnu-efi/pull/90. Arch and Debian don't seem to have done anything in particular, and they both have updated (see Debian buildlogs via `nix shell nixpkgs#debian-devscripts -c getbuildlog syslinux last amd64`).

Maybe something needs to be done à la [`0004-gnu-efi-from-debian.patch`](https://salsa.debian.org/images-team/syslinux/-/blob/fd054f07ebd38fb65525537c96216e0e826c3542/debian/patches/0004-gnu-efi-from-debian.patch) and [`0004-gnu-efi-from-arch.patch`](https://gitlab.archlinux.org/archlinux/packaging/packages/syslinux/-/blob/b5b8bc51b7978255f755be725a843bdc5cdbbefd/0004-gnu-efi-from-arch.patch)? This might have been an attempt to do something similar: https://github.com/NixOS/nixpkgs/commit/19453d29fcbdb9669256b48aba09750c157727bd, but I'm not sure. (also I just noticed the `# Fixes build with "modern" gnu-efi` comment got disconnected from `./import-efisetjmp.patch` during my cleanup 2 years ago :facepalm:)
