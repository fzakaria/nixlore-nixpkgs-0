From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Fri, 25 Sep 2026 19:04:25 +0000
Message-ID: <461159.rc4107763661@nixpkgs.nixlore.dev>
In-Reply-To: <461159.rc3945225340@nixpkgs.nixlore.dev>
References: <461159@nixpkgs.nixlore.dev> <461159.rc3945225340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461159#discussion_r4107763661
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vpp.nix b/nixos/tests/vpp.nix
> @@ -0,0 +1,122 @@
> [...]
> +        networking.interfaces = lib.mkForce { };
> +
> +        # install & enable igb_uio driver
> +        boot.extraModulePackages = [ config.boot.kernelPackages.dpdk-kmods ];
> +        boot.kernelModules = [ "igb_uio" ];
> +
> +        virtualisation.memorySize = 4096;
> +        boot.kernel.sysctl = {

I think it's better to have users setup hugepages and the kernel module explicitly:

1. Both are _very_ dependent on the hardware VPP is running on, to the point they'd get changed from the default in most cases anyway
2. There are multiple ways to load kernel modules and setup hugepages, so it'd be hard to ensure the defaults don't get enabled when they shouldn't (esp. for the kernel module, there isn't a way to check whether any module VPP can use is loaded or not). This is also why `silenceNoHugepages` exists, though it's not as much of a concern there since it's just a warning
3. Hugepages have a big impact on the system as a whole since they completely reserve GBs of memory, so I think it's generally safer to have users configure them explicitly rather than having a default

I added the disabled-by-default hugepage autosetup thing from the previous PR since it is pretty convenient, but I still really don't think it should be a default.

PS: Thanks for the review, sorry for taking so long to get to this!
