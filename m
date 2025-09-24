From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce NVIDIA(Mellanox) firmware and infiniband management tooling
Date: Wed, 24 Sep 2025 07:14:35 +0000
Message-ID: <440834.rc2374702804@nixpkgs.nixlore.dev>
In-Reply-To: <440834.rc2373224165@nixpkgs.nixlore.dev>
References: <440834@nixpkgs.nixlore.dev> <440834.rc2373224165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440834#discussion_r2374702804
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mft/default.nix b/pkgs/os-specific/linux/mft/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +  meta = {
> +    homepage = "https://network.nvidia.com/products/adapter-software/firmware-tools";
> +    description = "NVIDIA Firmware Tools, kernel package (mst_pci & mst_pciconf)";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;

Yeah, I know, I am not a fan how Nvidia/Mellanox does things, I will email them and check if they can expose tarballs online but I'm not optimistic, I'll double check if I've missed the code somewhere here on GitHub but I have a faint memory of searching around (they are closed source). Regarding the kernel modules, the open fabric alliance exists basically for this reason, i.e. since the closed drivers use the open interfaces towards the kernel they are not considered derivative works of the linux kernel. They only guarantee KBI stability against specific distribution versions, i.e. ubuntu 22.04 or redhat 8, stable kernel versions.

At any rate; The utils are useful, and needed, for infiniband network diagnostics.
