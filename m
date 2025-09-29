From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_zen.nvidia_x11: Failed to compile
Date: Mon, 29 Sep 2025 17:08:09 +0000
Message-ID: <447120.c3348096409@nixpkgs.nixlore.dev>
In-Reply-To: <447120@nixpkgs.nixlore.dev>
References: <447120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447120#issuecomment-3348096409
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why that is broken on the open driver but not the proprietary one.

But in general the drivers on nixos-stable are starting to become too outdated for the versions of the kernel that are being backported, so I recommend importing the `latest` driver from `nvidia-unstable` into your own configuration using `config.kernelPackages.nvidiaPackages.mkDriver`.

Drivers on unstable: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/nvidia-x11/default.nix
