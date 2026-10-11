From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Sun, 11 Oct 2026 18:12:49 +0000
Message-ID: <554125.c6112111848@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-6112111848
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 31\. My GPU is a GTX 1650 Ti (mobile). I specifically install the drivers via [`nixos-hardware`](https://github.com/NixOS/nixos-hardware/blob/master/dell/xps/15-9500/nvidia/default.nix), which appears to be picking the 595 driver (specifically 595.71.05, which is seemingly very old).
>      I don't use flakes, but ran `sudo nix-channel --update` about an hour ago and did a complete rebuild.

It is using the default, so `kernelPackages.nvidiaPackages.stable`. But the latest kernel isn't compatible with that driver on nixos-stable. So you will need to provide your own driver or use an older kernel.
