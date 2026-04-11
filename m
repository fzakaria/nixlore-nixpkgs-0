From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sat, 11 Apr 2026 15:07:55 +0000
Message-ID: <498612.rc3068190065@nixpkgs.nixlore.dev>
In-Reply-To: <498612.patch.dd7a67165843@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.patch.dd7a67165843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3068190065
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -394,10 +394,49 @@ in
> [...]
> +                "egl-x11"
> +              ];
> +              combineIcdPkgs =
> +                icd: pkgs:
> +                pkgs.symlinkJoin {
> +                  name = "nvidia-egl-external-platforms${lib.optionalString pkgs.stdenv.is32bit "-x32"}";
> +                  paths = lib.attrVals icd pkgs;
> +                  # Remediate incorrect priorities in pre-595 drivers,

```suggestion
                  # Remediate reversed priorities in pre-595 drivers,
```

Without the context that the driver loads the largest configuration first, the code below is harder to understand..
