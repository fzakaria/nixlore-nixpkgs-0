From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rt: remove
Date: Thu, 02 Apr 2026 14:54:47 +0000
Message-ID: <502889.c4178477924@nixpkgs.nixlore.dev>
In-Reply-To: <502889@nixpkgs.nixlore.dev>
References: <502889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502889#issuecomment-4178477924
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Ma27, that was miscommunication, for sure. Apologies!

This PR removes all rt kernels and replaces them with an exception.
I think it would be a good idea to instead replace the outdated trees with overridden standard kernels that just set the [few extra kernel options](https://github.com/NixOS/nixpkgs/blob/6201e203d09599479a3b3450ed24fa81537ebc4e/pkgs/os-specific/linux/kernel/linux-rt-6.6.nix#L47), like a slimmed down version of `hardenedKernelFor`, except it only touches the `structuredExtraConfig`.
It'd lower maintainance but keep the functionality.

Last few times I used the rt kernel on nixos machines, I didn't need to set any additional Kconfig options. I used it on high-performance routers (with VPP/DPDK) and also live audio/video production systems.

Hope that makes more sense!
