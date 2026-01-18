From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openziti's ziti and ziti-edge-tunnel programs
Date: Sun, 18 Jan 2026 05:19:43 +0000
Message-ID: <453502.c3764926493@nixpkgs.nixlore.dev>
In-Reply-To: <453502@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502#issuecomment-3764926493
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anthonyroussel thank you for looking into this and giving feedback!

I believe I fixed the things you mentioned. The only thing is using `lwip`'s source breaks as it's read only, so I left it pointing to a relative path copied in `preConfigure`. Also, the version check command failed until I added ziti's version under `GIT_VERSION`.


```nix
cmakeFlags = [
  (cmakeFeature "ZITI_SDK_DIR" "${ziti_sdk_src}")
  (cmakeFeature "FETCHCONTENT_SOURCE_DIR_LWIP" "../../deps/lwip")
  (cmakeFeature "FETCHCONTENT_SOURCE_DIR_LWIP-CONTRIB" "${lwip_contrib_src}")
  (cmakeFeature "FETCHCONTENT_SOURCE_DIR_SUBCOMMAND" "${subcommand_c_src}")
  (cmakeFeature "FETCHCONTENT_SOURCE_DIR_TLSUV" "${tlsuv_src}")

  (cmakeFeature "CMAKE_C_FLAGS" "-DZITI_VERSION=v${finalAttrs.version}")
  (cmakeFeature "CMAKE_CXX_FLAGS" "-DZITI_VERSION=v${finalAttrs.version}")
  (cmakeFeature "CMAKE_C_FLAGS" "-DGIT_VERSION=${finalAttrs.version}")
  (cmakeFeature "CMAKE_CXX_FLAGS" "-DGIT_VERSION=${finalAttrs.version}")
];

```

```
CMake Error: Could not open file for write in copy operation /nix/store/z32mfgd710f5zz3p0h79g9w9x1yqfz16-source/src/include/lwip/init.h.tmp
CMake Error: : System Error: Permission denied
CMake Error at /nix/store/z32mfgd710f5zz3p0h79g9w9x1yqfz16-source/src/Filelists.cmake:256 (configure_file):
  configure_file Problem configuring file
Call Stack (most recent call first):
  lib/ziti-tunnel/CMakeLists.txt:39 (include)


CMake Error: Could not open file for write in copy operation /nix/store/z32mfgd710f5zz3p0h79g9w9x1yqfz16-source/doc/doxygen/lwip.Doxyfile.tmp
CMake Error: : System Error: Permission denied
CMake Error at /nix/store/z32mfgd710f5zz3p0h79g9w9x1yqfz16-source/src/Filelists.cmake:263 (configure_file):
  configure_file Problem configuring file
Call Stack (most recent call first):
  lib/ziti-tunnel/CMakeLists.txt:39 (include)
  ```
