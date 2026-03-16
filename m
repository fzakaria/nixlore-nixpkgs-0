From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 07:46:11 +0000
Message-ID: <500215.rc2938676436@nixpkgs.nixlore.dev>
In-Reply-To: <500215.rc2938183781@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.rc2938183781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2938676436
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/package.nix b/pkgs/by-name/de/depthai-core/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +    (lib.cmakeBool "DEPTHAI_BUILD_PYTHON" buildPython)
> +    (lib.cmakeBool "DEPTHAI_BUILD_TESTS" buildTests)
> +    (lib.cmakeBool "DEPTHAI_BASALT_SUPPORT" basaltSupport)
> +    (lib.cmakeBool "DEPTHAI_OPENCV_SUPPORT" opencvSupport)
> +    (lib.cmakeBool "DEPTHAI_PCL_SUPPORT" pclSupport)
> +    (lib.cmakeBool "DEPTHAI_RTABMAP_SUPPORT" rtabmapSupport)
> +    (lib.cmakeBool "DEPTHAI_XTENSOR_SUPPORT" xtensorSupport)
> +  ];

The first three are done through `DEPTHAI_VCPKG_INTERNAL_ONLY`; have a look at the patches (I think this one should be upstreamed).
`DEPTHAI_ENABLE_LIBUSB` and `DEPTHAI_ENABLE_BACKWARD` are specified to be true by default.
`DEPTHAI_OPENCV_SUPPORT` is already there, I guess you accidentally missed it among the many flags.
