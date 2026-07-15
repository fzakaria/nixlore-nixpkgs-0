From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picasim: init at 1.4.0
Date: Wed, 15 Jul 2026 06:06:06 +0000
Message-ID: <538579.rc3584856887@nixpkgs.nixlore.dev>
In-Reply-To: <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
References: <538579@nixpkgs.nixlore.dev> <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538579#discussion_r3584856887
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picasim/package.nix b/pkgs/by-name/pi/picasim/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DPICASIM_ENABLE_VR=OFF"
> +    "-DSDL_VULKAN=OFF"
> +    "-DSDL_PIPEWIRE=OFF"
> +    "-DALSOFT_EXAMPLES=OFF"
> +    "-DALSOFT_TESTS=OFF"
> +  ];

Comments here was actually useful.


```suggestion
  cmakeFlags = [
    # Upstream's Linux-desktop default builds VR support, which then calls
    # find_package(OpenXR CONFIG REQUIRED) — no OpenXR input → build fails.
    "-DPICASIM_ENABLE_VR=OFF"
    # Vendored SDL2 Vulkan backend pulls khronos/vulkan.h which needs xcb/xcb.h;
    # PicaSim is OpenGL-only.
    "-DSDL_VULKAN=OFF"
    # Vendored SDL2: skip the pipewire backend (no input).
    "-DSDL_PIPEWIRE=OFF"
    # Vendored openal-soft: ship no examples/tests.
    "-DALSOFT_EXAMPLES=OFF"
    "-DALSOFT_TESTS=OFF"
  ];
```
