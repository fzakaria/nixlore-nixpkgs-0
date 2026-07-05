From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: 580.142 -> 580.173.02 (backport to release-26.05)
Date: Sun, 05 Jul 2026 13:02:03 +0000
Message-ID: <538400.c4886131618@nixpkgs.nixlore.dev>
In-Reply-To: <538400@nixpkgs.nixlore.dev>
References: <538400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538400#issuecomment-4886131618
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this backport fixes https://github.com/NixOS/nixpkgs/issues/538659 for me.

On nixos-26.05 with Linux 7.1.2, nvidiaPackages.legacy_580 at 580.142 fails to build due to the missing linux/of_gpio.h header. I tested 580.173.02 locally via mkDriver against the same kernel package set, and it builds/works.

Since Hydra does not build the unfree NVIDIA kernel modules, local confirmation may be useful here.
