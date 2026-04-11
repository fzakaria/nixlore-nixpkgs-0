From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sat, 11 Apr 2026 14:37:48 +0000
Message-ID: <498612.rc3068158894@nixpkgs.nixlore.dev>
In-Reply-To: <498612.patch.92e9c74a24c9@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.patch.92e9c74a24c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3068158894
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/egl-wayland2/package.nix b/pkgs/by-name/eg/egl-wayland2/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    libdrm
> +    wayland
> +    wayland-protocols
> +  ];
> +
> +  propagatedBuildInputs = [
> +    eglexternalplatform
> +  ];

I'm not actually sure why this needs to be propagated, since nothing should be linking to this library directly.

Maybe it can just be a buildInput?
