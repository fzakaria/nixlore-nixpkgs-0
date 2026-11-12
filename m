From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux_zen: Kernel panic
Date: Thu, 12 Nov 2026 21:57:46 +0000
Message-ID: <587387.c6837047154@nixpkgs.nixlore.dev>
In-Reply-To: <587387@nixpkgs.nixlore.dev>
References: <587387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587387#issuecomment-6837047154
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have been [fixed in zen2](https://github.com/zen-kernel/zen-kernel/commit/ba87bc06b9e6116ac55347f400d8a9b83c5267e7):

> When a BH worker runs a work item, the kernel reads through a NULL pointer and panics at boot.

It's already merged in Nixpkgs and if you use the `nixos-unstable-small` or `nixpkgs-unstable` channels all you have to do is update your system. If not, you can either wait a few days ([track here](https://nixpkgs-tracker.ocfox.me/?pr=586820)) or build a [custom kernel](https://wiki.nixos.org/wiki/Linux_kernel#Custom_configuration).

I'll leave this issue open just in case the fix doesn't work, but I'm fairly certain it would.
