From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-device-libs: cmake 4 compat by applying upstream patch
Date: Thu, 18 Sep 2025 18:26:42 +0000
Message-ID: <443947.c3309007580@nixpkgs.nixlore.dev>
In-Reply-To: <443947@nixpkgs.nixlore.dev>
References: <443947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443947#issuecomment-3309007580
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite my misgivings about it looking like it uses response files on all OSes, looks fine in diffoscope. Only diff is its own path.

```diff
--- /nix/store/2dlr4ab5wr1dr4052v3jv6qi2s4vgykc-rocm-device-libs-6.4.3
+++ /nix/store/qkm4nxmgp23zda54mn0n54bbc1i72lnm-rocm-device-libs-6.4.3
│   --- /nix/store/2dlr4ab5wr1dr4052v3jv6qi2s4vgykc-rocm-device-libs-6.4.3/lib
├── +++ /nix/store/qkm4nxmgp23zda54mn0n54bbc1i72lnm-rocm-device-libs-6.4.3/lib
│ │   --- /nix/store/2dlr4ab5wr1dr4052v3jv6qi2s4vgykc-rocm-device-libs-6.4.3/lib/cmake
│ ├── +++ /nix/store/qkm4nxmgp23zda54mn0n54bbc1i72lnm-rocm-device-libs-6.4.3/lib/cmake
│ │ │   --- /nix/store/2dlr4ab5wr1dr4052v3jv6qi2s4vgykc-rocm-device-libs-6.4.3/lib/cmake/AMDDeviceLibs
│ │ ├── +++ /nix/store/qkm4nxmgp23zda54mn0n54bbc1i72lnm-rocm-device-libs-6.4.3/lib/cmake/AMDDeviceLibs
│ │ │ │   --- /nix/store/2dlr4ab5wr1dr4052v3jv6qi2s4vgykc-rocm-device-libs-6.4.3/lib/cmake/AMDDeviceLibs/AMDDeviceLibsConfig.cmake
│ │ │ ├── +++ /nix/store/qkm4nxmgp23zda54mn0n54bbc1i72lnm-rocm-device-libs-6.4.3/lib/cmake/AMDDeviceLibs/AMDDeviceLibsConfig.cmake
│ │ │ │ @@ -4,15 +4,15 @@
│ │ │ │  string(MAKE_C_IDENTIFIER "${CMAKE_CURRENT_LIST_FILE}" _PACKAGE_ID)
│ │ │ │  if(DEFINED ${_GUARD_FILE_${_PACKAGE_ID}})
│ │ │ │      return()
│ │ │ │  endif()
│ │ │ │  set(${_GUARD_FILE_${_PACKAGE_ID}} On)
│ │ │ │  endif()
│ │ │ │  
│ │ │ │ +set(AMD_DEVICE_LIBS_PREFIX "/nix/store/qkm4nxmgp23zda54mn0n54bbc1i72lnm-rocm-device-libs-6.4.3")
│ │ │ │ -set(AMD_DEVICE_LIBS_PREFIX "/nix/store/2dlr4ab5wr1dr4052v3jv6qi2s4vgykc-rocm-device-libs-6.4.3")
│ │ │ │  
│ │ │ │  add_library(oclc_abi_version_400 STATIC IMPORTED)
│ │ │ │  set_target_properties(oclc_abi_version_400 PROPERTIES
│ │ │ │    IMPORTED_LOCATION "${AMD_DEVICE_LIBS_PREFIX}/amdgcn/bitcode/oclc_abi_version_400.bc")
│ │ │ │  add_library(oclc_abi_version_500 STATIC IMPORTED)
│ │ │ │  set_target_properties(oclc_abi_version_500 PROPERTIES
│ │ │ │    IMPORTED_LOCATION "${AMD_DEVICE_LIBS_PREFIX}/amdgcn/bitcode/oclc_abi_version_500.bc")
```

Let's ship it!
