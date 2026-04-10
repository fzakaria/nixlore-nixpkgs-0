From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 16:18:40 +0000
Message-ID: <498612.rc3065472840@nixpkgs.nixlore.dev>
In-Reply-To: <498612.patch.dd7a67165843@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.patch.dd7a67165843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3065472840
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -394,10 +408,47 @@ in
> [...]
> +                "egl-x11"
> +              ];
> +              combineIcdPkgs =
> +                icd: pkgs:
> +                pkgs.symlinkJoin {
> +                  name = "nvidia-egl-external-platforms${lib.optionalString pkgs.stdenv.is32bit "-x32"}";
> +                  paths = lib.attrVals icd pkgs;
> +                  # https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4034876793

```suggestion
                  # Remediate incorrect priorities in pre-595 drivers,
                  # https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4034876793
```
