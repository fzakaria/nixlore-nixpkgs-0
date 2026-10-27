From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/67] rocmPackages_10.rocfft: init at 10.1
Date: Tue, 27 Oct 2026 04:26:40 +0000
Message-ID: <579526.patch.abc136950bb2@nixpkgs.nixlore.dev>
In-Reply-To: <579526@nixpkgs.nixlore.dev>
References: <579526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579526/commits/abc136950bb29d8c9a72e6986754f1d362f033ca
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocfft copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From the mass bump:
- rocfft: rebase log-every-n-aot-jobs.patch onto the 10.1 source.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  2 ++
 .../rocm-modules/10/rocfft/default.nix        |  6 ++--
 .../10/rocfft/log-every-n-aot-jobs.patch      | 32 ++++++-------------
 3 files changed, 15 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 6474b4cb9666..cddfb9078d17 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -111,6 +111,8 @@ let
 
       hiprand = self.callPackage ./hiprand { };
 
+      rocfft = self.callPackage ./rocfft { };
+
       mscclpp = self.callPackage ../mscclpp { };
 
       rccl = self.callPackage ./rccl { };
diff --git a/pkgs/development/rocm-modules/10/rocfft/default.nix b/pkgs/development/rocm-modules/10/rocfft/default.nix
index c48529ac5a83..53ab3ae97693 100644
--- a/pkgs/development/rocm-modules/10/rocfft/default.nix
+++ b/pkgs/development/rocm-modules/10/rocfft/default.nix
@@ -20,17 +20,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocfft${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocfft"
       "shared"
     ];
-    hash = "sha256-RjWMzLX0nBA8ClweJ8YgRTn+Nzt/VUkOoSw3jMQ3IWg=";
+    hash = "sha256-N7bqrYrrYg9p6YnG7UcvOL7qYDPD/XwKUj7Jco57/oY=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocfft";
 
diff --git a/pkgs/development/rocm-modules/10/rocfft/log-every-n-aot-jobs.patch b/pkgs/development/rocm-modules/10/rocfft/log-every-n-aot-jobs.patch
index 266f495d3e7c..6b366860f5c4 100644
--- a/pkgs/development/rocm-modules/10/rocfft/log-every-n-aot-jobs.patch
+++ b/pkgs/development/rocm-modules/10/rocfft/log-every-n-aot-jobs.patch
@@ -1,11 +1,10 @@
 diff --git a/library/src/rocfft_aot_helper.cpp b/library/src/rocfft_aot_helper.cpp
-index f0a889f4..452eb37f 100644
---- a/library/src/rocfft_aot_helper.cpp
-+++ b/library/src/rocfft_aot_helper.cpp
-@@ -771,26 +771,22 @@ int main(int argc, char** argv)
+--- a/library/src/rocfft_aot_helper.cpp	2026-09-23 08:37:25.278407528 -0700
++++ b/library/src/rocfft_aot_helper.cpp	2026-09-23 08:37:25.298619033 -0700
+@@ -786,12 +786,19 @@
      for(size_t i = 0; i < NUM_THREADS; ++i)
      {
-         threads.emplace_back([&queue, &gpu_archs]() {
+         threads.emplace_back([&queue, &gpu_archs, &rtc_helper]() {
 +            int compile_count = 0;
              while(true)
              {
@@ -13,23 +12,12 @@ index f0a889f4..452eb37f 100644
                  if(item.kernel_name.empty())
                      break;
  
++                // Emit periodic progress so the Nix builder does not time out on the
++                // long, otherwise-silent ahead-of-time kernel compile step.
 +                if(++compile_count % 16 == 0)
-+                    std::cerr << "rocfft_aot_helper processing " << item.kernel_name << std::endl << std::flush;
++                    std::cerr << "rocfft_aot_helper processing " << item.kernel_name
++                              << std::endl
++                              << std::flush;
                  for(const auto& gpu_arch : gpu_archs)
                  {
--                    if(item.sol_arch_name.empty())
-+                    if(item.sol_arch_name.empty() || gpu_arch.find(item.sol_arch_name) != std::string::npos)
-                     {
-                         RTCCache::cached_compile(
-                             item.kernel_name, gpu_arch, item.generate_src, generator_sum());
-                     }
--                    else if(gpu_arch.find(item.sol_arch_name) != std::string::npos)
--                    {
--                        // std::cout << "arch: " << gpu_arch
--                        //           << ", solution-kernel: " << item.kernel_name << std::endl;
--                        RTCCache::cached_compile(
--                            item.kernel_name, gpu_arch, item.generate_src, generator_sum());
--                    }
-                 }
-             }
-         });
+                     if(item.sol_arch_name.empty())
