From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocprofiler-register: patch old glog cmake policy version
Date: Sat, 20 Sep 2025 00:21:18 +0000
Message-ID: <444473.patch.d1d2b2160ce3@nixpkgs.nixlore.dev>
In-Reply-To: <444473@nixpkgs.nixlore.dev>
References: <444473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444473/commits/d1d2b2160ce36ac390026f3f76e0b3cb4709c6da
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rocprofiler-register vendors CMake 4 incompatible glog. Using system versions of vendored deps is currently non-trivial.
---
 .../rocm-modules/6/rocprofiler-register/default.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/6/rocprofiler-register/default.nix
index 4b580f47674c..7a3a0b004c97 100644
--- a/pkgs/development/rocm-modules/6/rocprofiler-register/default.nix
+++ b/pkgs/development/rocm-modules/6/rocprofiler-register/default.nix
@@ -28,12 +28,19 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  # vendored glog is too old and breaks on CMake 4, gets bumped in ROCm 7.0
+  postPatch = ''
+    substituteInPlace external/glog/cmake/GetCacheVariables.cmake \
+      --replace-fail "(VERSION 3.3)" "(VERSION 3.5)"
+  '';
+
   nativeBuildInputs = [
     cmake
     clang
     clr
   ];
 
+  # TODO(@LunNova): use system fmt&glog once upstream fixes flag to not vendor
   buildInputs = [
     numactl
     libpciaccess
