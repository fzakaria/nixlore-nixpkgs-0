From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Set mmap ASLR entropy dynamically
Date: Mon, 27 Apr 2026 12:48:09 +0000
Message-ID: <513771.c4327080184@nixpkgs.nixlore.dev>
In-Reply-To: <513771@nixpkgs.nixlore.dev>
References: <513771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513771#issuecomment-4327080184
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we just set the `ARCH_MMAP_RND_BITS` default appropriately in the relevant Kconfigs instead? (I wonder if there’s a good reason to not just have that be `ARCH_MMAP_RND_BITS_MAX`…)

I have no opinion or stake in this. Given that [we use the NixOS kernel configs framework](https://github.com/nix-community/nixos-apple-silicon/blob/main/apple-silicon-support/packages/linux-asahi/default.nix#L37) in nixos-apple-silicon and essentially build a NixOS distro kernel with the Asahi patchset this would work fine and apply the improved ASLR entropy there too. I don't know about the rpi kernel (or I guess we don't care much about it, since it will be removed after the branchoff).

So feel free to open an alternative PR with any other option you see fit.
