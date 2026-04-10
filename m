From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 16:06:53 +0000
Message-ID: <498612.rc3065411335@nixpkgs.nixlore.dev>
In-Reply-To: <498612.patch.dd7a67165843@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.patch.dd7a67165843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3065411335
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -394,10 +408,47 @@ in
> [...]
> +              icd = [
> +                "egl-gbm"
> +                "egl-wayland"
> +              ]
> +              ++ lib.optionals (lib.versionAtLeast nvidia_x11.version "560") [
> +                "egl-wayland2"
> +                "egl-x11"
> +              ];

A comment (better yet an url) for how you found these values&thresholds would be very appreciated 🙏🏿
