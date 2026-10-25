From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Window is empty
Date: Sun, 25 Oct 2026 20:57:59 +0000
Message-ID: <578970.c6403175768@nixpkgs.nixlore.dev>
In-Reply-To: <578970@nixpkgs.nixlore.dev>
References: <578970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578970#issuecomment-6403175768
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sudo bootctl list` does indeed confirm that the kernel version changed, from 6.18.56 to 6.18.58. But setting `boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_12;`, bringing the kernel down to 6.12.114, did _not_ help. So either the same regression is in 6.12.114, or it is not related to the kernel version.

Update: Reverting the nixpkgs commit did fix it, though, so I suspect the issue is with the Obsidian package or its dependencies.
