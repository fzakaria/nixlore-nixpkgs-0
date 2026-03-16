From: "solonovamax" <solonovamax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 05:10:21 +0000
Message-ID: <500215.rc2938183781@nixpkgs.nixlore.dev>
In-Reply-To: <500215.patch.876fedc7ccbe@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.patch.876fedc7ccbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2938183781
X-GitHub-Login: solonovamax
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

phodina's PR has the following flags:
- `DEPTHAI_XTENSOR_EXTERNAL`: this is still necessary if you want xtensor support: https://github.com/luxonis/depthai-core/blob/ca7d6dea147c525ee8c7638d4c266ce59810d519/cmake/depthaiDependencies.cmake#L94-L117
- `DEPTHAI_JSON_EXTERNAL`: this is still necessary, otherwise it tries to use `FetchContent`: https://github.com/luxonis/depthai-core/blob/ca7d6dea147c525ee8c7638d4c266ce59810d519/cmake/depthaiDependencies.cmake#L127-L140
- `DEPTHAI_LIBNOP_EXTERNAL`: this is still necessary, otherwise it tries to use `FetchContent`: https://github.com/luxonis/depthai-core/blob/ca7d6dea147c525ee8c7638d4c266ce59810d519/cmake/depthaiDependencies.cmake#L142-L160
- `DEPTHAI_ENABLE_LIBUSB`: necessary if you want libusb. you want usb capabilities, right? you have libusb added as a dependency.
- `DEPTHAI_ENABLE_BACKWARD`: necessary if you want to use backward-cpp, which you have added as a dependency.
- `DEPTHAI_OPENCV_SUPPORT`: probably good to have a flag for this to enable/disable it?
