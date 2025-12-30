From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvrhi: init at 0-unstable-2025-12-16
Date: Tue, 30 Dec 2025 11:33:27 +0000
Message-ID: <475287.patch.e41c62582132@nixpkgs.nixlore.dev>
In-Reply-To: <475287@nixpkgs.nixlore.dev>
References: <475287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475287/commits/e41c62582132ae1130c68e7ebff837f0dbb526e4
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvrhi/package.nix             | 60 +++++++++++++++++++
 .../nvrhi/patches/0001-Fix-CMakeLists.patch   | 37 ++++++++++++
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvrhi/package.nix
 create mode 100644 pkgs/by-name/nv/nvrhi/patches/0001-Fix-CMakeLists.patch

diff --git a/pkgs/by-name/nv/nvrhi/package.nix b/pkgs/by-name/nv/nvrhi/package.nix
new file mode 100644
index 000000000000..068c5870cfd6
--- /dev/null
+++ b/pkgs/by-name/nv/nvrhi/package.nix
@@ -0,0 +1,60 @@
+{
+  cmake,
+  directx-headers,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  vulkan-headers,
+  d3d11 ? stdenv.hostPlatform.isWindows,
+  d3d12 ? stdenv.hostPlatform.isWindows,
+  validation ? true,
+  vulkan ? stdenv.hostPlatform.isLinux,
+}:
+
+stdenv.mkDerivation {
+  pname = "nvrhi";
+  version = "0-unstable-2025-12-16";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA-RTX";
+    repo = "NVRHI";
+    rev = "92a13688a5186ca76612517234490cfe72f3e7d1";
+    hash = "sha256-8WzGgXOcYTXNSJyRYtMl/dIbe7Qrq33/MJz6MeoonWs=";
+  };
+
+  patches = [
+    # Required; upstream hardcodes the expectation that Vulkan/DirectX headers be included as a submodule.
+    ./patches/0001-Fix-CMakeLists.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals vulkan [
+    vulkan-headers
+  ]
+  ++ lib.optionals (d3d11 || d3d12) [
+    directx-headers
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "NVRHI_BUILD_SHARED" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "NVRHI_WITH_VALIDATION" validation)
+    (lib.cmakeBool "NVRHI_WITH_VULKAN" vulkan)
+    (lib.cmakeBool "NVRHI_WITH_DX11" d3d11)
+    (lib.cmakeBool "NVRHI_WITH_DX12" d3d12)
+  ];
+
+  meta = {
+    description = "NVIDIA Hardware Rendering Interface";
+    homepage = "https://github.com/NVIDIA-RTX/NVRHI";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bearfm ];
+    platforms = lib.platforms.linux ++ lib.platforms.windows;
+  };
+}
diff --git a/pkgs/by-name/nv/nvrhi/patches/0001-Fix-CMakeLists.patch b/pkgs/by-name/nv/nvrhi/patches/0001-Fix-CMakeLists.patch
new file mode 100644
index 000000000000..2001dac6823a
--- /dev/null
+++ b/pkgs/by-name/nv/nvrhi/patches/0001-Fix-CMakeLists.patch
@@ -0,0 +1,37 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 5d1797e..3f9300a 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -61,20 +61,8 @@ endif()
+ 
+ set(CMAKE_MODULE_PATH ${CMAKE_CURRENT_SOURCE_DIR}/cmake)
+ 
+-if (NVRHI_WITH_VULKAN AND NOT TARGET Vulkan-Headers AND NOT TARGET Vulkan::Headers)
+-    add_subdirectory(thirdparty/Vulkan-Headers)
+-endif()
+-
+-if(NVRHI_WITH_DX12 AND NOT TARGET DirectX-Headers AND NOT TARGET Microsoft::DirectX-Headers)
+-    add_subdirectory(thirdparty/DirectX-Headers)
+-endif()
+ 
+ if (NVRHI_WITH_RTXMU)
+-    if (TARGET Vulkan-Headers)
+-        get_target_property(RTXMU_VULKAN_INCLUDE_DIR Vulkan-Headers INTERFACE_INCLUDE_DIRECTORIES)
+-    elseif (TARGET Vulkan::Headers)
+-        get_target_property(RTXMU_VULKAN_INCLUDE_DIR Vulkan::Headers INTERFACE_INCLUDE_DIRECTORIES)
+-    endif()
+ 
+     option(RTXMU_WITH_VULKAN "" ${NVRHI_WITH_VULKAN})
+     option(RTXMU_WITH_D3D12 "" ${NVRHI_WITH_DX12})
+@@ -325,11 +313,6 @@ if (NVRHI_WITH_VULKAN)
+         target_link_libraries(${nvrhi_vulkan_target} PUBLIC rtxmu)
+     endif()
+ 
+-    if (TARGET Vulkan-Headers)
+-        target_link_libraries(${nvrhi_vulkan_target} PRIVATE Vulkan-Headers)
+-    elseif (TARGET Vulkan::Headers)
+-        target_link_libraries(${nvrhi_vulkan_target} PRIVATE Vulkan::Headers)
+-    endif()
+ 
+     if (NVRHI_WITH_AFTERMATH)
+         target_link_libraries(${nvrhi_vulkan_target} PUBLIC aftermath)
