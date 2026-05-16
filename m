From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Enable systemd stage 1 by default
Date: Sat, 16 May 2026 18:42:35 +0000
Message-ID: <435781.c4467785066@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781#issuecomment-4467785066
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, apologies. The systemd test was a known failure and merging without fixing that was an oversight. That said, it's a very specific failure that's very unlikely to be relevant to anyone. See: https://github.com/systemd/systemd/pull/38767

Specifically, the impact is limited to systems where `/nix/store` is an overlayfs ***and*** one of its constituent directories (`lowerdir`, `upperdir`, `workdir`) is a mounted file system like `9p` where an unmount with `MNT_FORCE` renders it unusable for others holding the same mount. This is really weird, because most file systems don't behave differently with `MNT_FORCE` *at all*. But I'll try to explain how to know if you're affected.

With a file system at `/foo`, if you `mount --bind /foo /bar`, and then `umount -f` either `/foo` or `/bar`, and the other one starts to yield IO errors on access, then that file system is affected. If `systemd-shutdown` depends on such a file system to function, and that file system isn't one of `/`, `/usr`, or `/nix/store` (which are not unmounted this way), then you will be affected by the same situation that affects the test. The reason it affects the test despite the overlay being mounted at `/nix/store` is because the overlay is not the problem; the 9p at `/nix/.ro-store` is the problem, and 9p file systems become broken as soon as any mountpoint is unmounted with `MNT_FORCE`. The overlayfs holds an in-kernel reference to this file system, even though userspace loses its last reference to it when it's unmounted. 9p becoming unusable after any `MNT_FORCE` even though it's still active is arguably a kernel bug.
