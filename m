From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Sun, 06 Sep 2026 20:48:13 +0000
Message-ID: <461159.rc3945225340@nixpkgs.nixlore.dev>
In-Reply-To: <461159.patch.fcb3f95ae565@nixpkgs.nixlore.dev>
References: <461159@nixpkgs.nixlore.dev> <461159.patch.fcb3f95ae565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461159#discussion_r3945225340
X-GitHub-Login: SuperSandro2000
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

Should this not be as a default in the module?
