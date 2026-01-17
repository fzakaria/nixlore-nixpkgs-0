From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openziti's ziti and ziti-edge-tunnel programs
Date: Sat, 17 Jan 2026 01:46:42 +0000
Message-ID: <453502.rc2700527813@nixpkgs.nixlore.dev>
In-Reply-To: <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev> <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502#discussion_r2700527813
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti-edge-tunnel/package.nix b/pkgs/by-name/zi/ziti-edge-tunnel/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    "-DCMAKE_C_FLAGS=-DZITI_VERSION=v${finalAttrs.version}"
> +    "-DCMAKE_CXX_FLAGS=-DZITI_VERSION=v${finalAttrs.version}"
> +    "-DFETCHCONTENT_SOURCE_DIR_LWIP=../deps/lwip"
> +    "-DFETCHCONTENT_SOURCE_DIR_LWIP-CONTRIB=../deps/lwip-contrib"
> +    "-DFETCHCONTENT_SOURCE_DIR_SUBCOMMAND=../deps/subcommand.c"
> +    "-DFETCHCONTENT_SOURCE_DIR_TLSUV=../deps/tlsuv"
> +    "-DDOXYGEN_OUTPUT_DIR=/tmp/doxygen"
> +    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"

```suggestion
    (lib.cmakeBool "ENABLE_VCPKG" false)
    (lib.cmakeBool "DISABLE_SEMVER_VERIFICATION" true)
    (lib.cmakeBool "DISABLE_LIBSYSTEMD_FEATURE" true) # Disable direct integration to use resolvectl fallback
    (lib.cmakeFeature "ZITI_SDK_DIR" "${ziti_sdk_src}")
    (lib.cmakeFeature "ZITI_SDK_VERSION" "1.8.5")
    # Ensure a concrete version is embedded; upstream library stringifies ZITI_VERSION
    (lib.cmakeFeature "CMAKE_C_FLAGS" "-DZITI_VERSION=v${finalAttrs.version}")
    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DZITI_VERSION=v${finalAttrs.version}")
    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LWIP" "${lwip_src}")
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LWIP-CONTRIB" "${lwip_contrib_src}")
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SUBCOMMAND" "${subcommand_c_src}")
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TLSUV" "${tlsuv_src}")
    (lib.cmakeFeature "DOXYGEN_OUTPUT_DIR" "/tmp/doxygen")
```

We can use the cmakeBool / cmakeFeature helpers here.
