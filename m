From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Fri, 08 May 2026 15:38:06 +0000
Message-ID: <517991.rc3209713053@nixpkgs.nixlore.dev>
In-Reply-To: <517991.patch.a7be344fe775@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev> <517991.patch.a7be344fe775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#discussion_r3209713053
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tzpfms.nix b/nixos/modules/system/boot/tzpfms.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +  datasetToPool = x: lib.elemAt (lib.splitString "/" x) 0;
> +
> +  pools = lib.unique (map datasetToPool cfg.datasets);
> +
> +  # Only include initrd resources if datasets belong to pools that need initrd import.
> +  # A pool needs initrd import if it has neededForBoot filesystems OR is a tzpfms root pool.
> +  needsInitrd = cfg.enable && pools != [ ];

Why does this always happen in stage 1? The code is added to the stage 2 service regardless, and I don't see a reason it wouldn't work in stage 2.
