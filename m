From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deviceTree: apply_overlays: Use libufdt instead of libfdt
Date: Tue, 07 Apr 2026 05:25:34 +0000
Message-ID: <506429.rc3043019904@nixpkgs.nixlore.dev>
In-Reply-To: <506429.rc3043001933@nixpkgs.nixlore.dev>
References: <506429@nixpkgs.nixlore.dev> <506429.rc3043001933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506429#discussion_r3043019904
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

I think if we were to allow for using different overlay tools, having a fixed, strictly-named set of supported tools would make more sense, that way it doesn't have to use as much heuristics. Even then, I'm not sure if the complexity added here is worth it, since like you mentioned, we do have a nicer way of just using the python library and underlying C bindings with dtc/libfdt, just without the error message. Regardless, I think we can get in the other packaging changes outside of this PR, so these changes could get resolved separately.
