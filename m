From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deviceTree: apply_overlays: Use libufdt instead of libfdt
Date: Tue, 07 Apr 2026 18:01:25 +0000
Message-ID: <506429.rc3046938743@nixpkgs.nixlore.dev>
In-Reply-To: <506429.rc3043001933@nixpkgs.nixlore.dev>
References: <506429@nixpkgs.nixlore.dev> <506429.rc3043001933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506429#discussion_r3046938743
X-GitHub-Login: elliotberman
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

I think you're saying let's drop the heuristic and only support `ufdt_apply_overlay`. I've done that now and relied on `ufdt_apply_overlay` being on PATH. I think this is fine since apply_overlays.py is *only* used in `applyOverlays` which puts it on PATH.
