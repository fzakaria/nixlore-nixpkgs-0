From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: Address multiple issues with zswap configuration
Date: Fri, 08 May 2026 11:51:30 +0000
Message-ID: <517915.rc3208450528@nixpkgs.nixlore.dev>
In-Reply-To: <517915.rc3207312812@nixpkgs.nixlore.dev>
References: <517915@nixpkgs.nixlore.dev> <517915.rc3207312812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915#discussion_r3208450528
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/zswap.nix b/nixos/modules/system/boot/zswap.nix

From what I can tell, I don't think so. In the case that `zpoolSupported == false`, then we know that `cfg.zpool == "zsmalloc"` (since otherwise the new assert would fail), and it look like zsmalloc *can* be compiled as a module, in which case adding it to the kernel modules here makes sense. I'm not all too familiar with the modules system in the kernel, though, so I can't say for certain whether this is correct or not. If you want, I *can* make it conditional, but I don't think at the very least it's causing any harm to leave it here.
