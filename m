From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Thu, 28 Aug 2025 15:43:20 +0000
Message-ID: <431973.c3234028194@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3234028194
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for nvtx3 include fail:

```diff
diff --git a/cmake/Dependencies.cmake b/cmake/Dependencies.cmake
index a93386c27f8..7c6b98006bf 100644
--- a/cmake/Dependencies.cmake
+++ b/cmake/Dependencies.cmake
@@ -967,7 +967,7 @@ endif()
 
 # ---[ nvtx
 if(USE_SYSTEM_NVTX)
-  find_path(nvtx3_dir NAMES nvtx3 PATHS ${CUDA_INCLUDE_DIRS})
+  find_path(nvtx3_dir NAMES nvtx3/nvtx3.hpp PATHS ${CUDA_INCLUDE_DIRS})
   find_package_handle_standard_args(nvtx3 DEFAULT_MSG nvtx3_dir)
   if(NOT nvtx3_FOUND)
     message(WARNING "Cannot find system NVTX3, find shipped NVTX3 instead")
@@ -977,9 +977,10 @@ if(NOT TARGET CUDA::nvtx3)
   add_library(CUDA::nvtx3 INTERFACE IMPORTED)
 endif()
 if(NOT nvtx3_dir)
-  find_path(nvtx3_dir NAMES nvtx3 PATHS "${PROJECT_SOURCE_DIR}/third_party/NVTX/c/include" NO_DEFAULT_PATH)
-  target_include_directories(CUDA::nvtx3 INTERFACE "${nvtx3_dir}")
+  find_path(nvtx3_dir NAMES nvtx3/nvtx3.hpp PATHS "${PROJECT_SOURCE_DIR}/third_party/NVTX/c/include" NO_DEFAULT_PATH)
 endif()
+target_include_directories(CUDA::nvtx3 INTERFACE "${nvtx3_dir}")
+message(STATUS "Using NVTX3 include directory: ${nvtx3_dir}")
 
 
 # ---[ HIP
```

I can try to upstream this later but not immediately - need to discuss first because the change to unconditionally use nvtx3 was reverted after 2.8.0 was cut and it's not clear if it will be needed.
