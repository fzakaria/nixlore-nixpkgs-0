From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino: disable SVE codegen on AArch64
Date: Sun, 11 Oct 2026 11:51:31 +0000
Message-ID: <572779.patch.32f8db28ddf7@nixpkgs.nixlore.dev>
In-Reply-To: <572779@nixpkgs.nixlore.dev>
References: <572779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572779/commits/32f8db28ddf7a72430b8ec000994ef41b64c7e46
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/gcc-16-fix.patch | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openvino/gcc-16-fix.patch b/pkgs/by-name/op/openvino/gcc-16-fix.patch
index 26d3183ea093..7b41e5da0209 100644
--- a/pkgs/by-name/op/openvino/gcc-16-fix.patch
+++ b/pkgs/by-name/op/openvino/gcc-16-fix.patch
@@ -2,16 +2,13 @@ diff --git a/cmake/developer_package/compile_flags/functions.cmake b/cmake/devel
 index baff79893fe0..a2ca8fa764c1 100644
 --- a/cmake/developer_package/compile_flags/functions.cmake
 +++ b/cmake/developer_package/compile_flags/functions.cmake
-@@ -290,7 +290,11 @@ macro(ov_arm_sve_optimization_flags flags)
+@@ -290,7 +290,8 @@ macro(ov_arm_sve_optimization_flags flags)
                  # (svld1/svmla_f32/...) and are unaffected. Both GCC and Clang auto-vectorize to SVE here,
                  # but the knob is compiler-specific (Android/MSVC/IntelLLVM handled above).
                  if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
 -                    list(APPEND ${flags} --param=aarch64-autovec-preference=1)
-+                    if(CMAKE_CXX_COMPILER_VERSION VERSION_GREATER_EQUAL 16)
-+                        list(APPEND ${flags} --param=aarch64-autovec-preference=asimd-only)
-+                    else()
-+                        list(APPEND ${flags} --param=aarch64-autovec-preference=1)
-+                    endif()
++                    # Nixpkgs: prefer ASIMD over SVE; SVE SIGILLs on SVE-less SoCs (e.g. RK3588).
++                    list(APPEND ${flags} --param=aarch64-autovec-preference=asimd-only)
                  elseif(CMAKE_CXX_COMPILER_ID MATCHES "^(Clang|AppleClang)$")
                      list(APPEND ${flags} -mllvm -scalable-vectorization=off)
                  endif()
