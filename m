From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deviceTree: apply_overlays: Use libufdt instead of libfdt
Date: Tue, 07 Apr 2026 05:20:20 +0000
Message-ID: <506429.rc3043001933@nixpkgs.nixlore.dev>
In-Reply-To: <506429.patch.22c4d3d433c4@nixpkgs.nixlore.dev>
References: <506429@nixpkgs.nixlore.dev> <506429.patch.22c4d3d433c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506429#discussion_r3043001933
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/device-tree/apply_overlays.py b/pkgs/os-specific/linux/device-tree/apply_overlays.py
> @@ -35,39 +37,31 @@ def get_compatible(fdt) -> set[str]:
>          else:
>              raise e
>  
> +def apply_overlay(base: Path, dtbo: Path, tool: Path):
> +    temp = base.with_suffix(".tmp")
> +    if tool.endswith("ufdt_apply_overlay"):

😢
