From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xen: add basic documentation
Date: Mon, 02 Feb 2026 20:19:54 +0000
Message-ID: <483279.rc2756009918@nixpkgs.nixlore.dev>
In-Reply-To: <483279.patch.a24d6665783c@nixpkgs.nixlore.dev>
References: <483279@nixpkgs.nixlore.dev> <483279.patch.a24d6665783c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483279#discussion_r2756009918
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen.md b/nixos/modules/virtualisation/xen.md
> @@ -0,0 +1,61 @@
> [...]
> +{option}`virtualisation.xen.enable` option. There are various hardware and
> +software requirements to running a Xen Domain 0; the module is configured to
> +prevent running Xen on a NixOS system that does not meet the software
> +requirements. (i.e. a NixOS system that uses the legacy, scripted initial
> +ramdisk.) The module does not yet check if the hardware requirements are met:
> +please manually ensure that the target machine supports
> +[SLAT](Second_Level_Address_Translation) and
> +[IOMMU](https://en.wikipedia.org/wiki/Input%E2%80%93output_memory_management_unit).

Should we make a note here that the IOMMU requirement can be dropped if you use a PV dom0? I've tested this in previous NixOS releases on machines with broken IOMMUs and I was able to boot and start PV guests, maybe we can state the IOMMU is required for PVH dom0?
