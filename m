From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/58] rocmPackages_10.rocprofiler-register: init at 10.1
Date: Tue, 27 Oct 2026 04:25:58 +0000
Message-ID: <579522.patch.21a2bd5090b5@nixpkgs.nixlore.dev>
In-Reply-To: <579522@nixpkgs.nixlore.dev>
References: <579522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579522/commits/21a2bd5090b5e2c612a5e5e5dacedb5338833e92
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocprofiler-register copy from the previous
commit to ROCm 10.1 and add it to the rocmPackages_10 scope.

From the mass bump:
- rocprofiler-register: drop 3 fetchpatches now upstream.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  3 ++
 .../10/rocprofiler-register/default.nix       | 29 ++-----------------
 2 files changed, 6 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 0b51f8101a9f..037a55b1cb30 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -46,6 +46,9 @@ let
       rocm-docs-core = python3Packages.callPackage ../rocm-docs-core { };
 
       hipcc = self.callPackage ../hipcc { stdenv = origStdenv; };
+      rocprofiler-register = self.callPackage ./rocprofiler-register {
+        inherit (llvm) clang;
+      };
     }
   );
 in
diff --git a/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix
index 710985790d70..7effd89bd26f 100644
--- a/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix
+++ b/pkgs/development/rocm-modules/10/rocprofiler-register/default.nix
@@ -17,43 +17,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprofiler-register";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocprofiler-register"
       "shared"
     ];
-    hash = "sha256-XhxED3LHIjxBcSVyyEC3pgg0fyKyfKtHkF7umExSboM=";
+    hash = "sha256-/y+ZerbaSKyHfEttomNtmF5zccnpqsQFNw/5gjGBuyA=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocprofiler-register";
 
-  patches = [
-    (fetchpatch {
-      # [rocprofiler-sdk][rocprofiler-register] add CPackComponent
-      url = "https://github.com/ROCm/rocm-systems/commit/ef7253365c420ca486f074b9e9119a222e30fea0.patch";
-      hash = "sha256-dwqvZ4AaTcOk2mSnxgHp/NbhjlD8W6KVz1H5ZF4i/Tw=";
-      relative = "projects/rocprofiler-register";
-    })
-    (fetchpatch {
-      # [rocprofiler-register] Fix compilation with system fmt/glog
-      url = "https://github.com/ROCm/rocm-systems/commit/c8ad2522083c6e00539ce5c1c22df766c20084fb.patch";
-      hash = "sha256-VloRKV6kUzIfIInltx/bV1EM0FUfeQZrVAx6qgdsLyg=";
-      relative = "projects/rocprofiler-register";
-    })
-    (fetchpatch {
-      # fix(rocprofiler-sdk): include fmt/format.h instead of fmt/core.h for fmt::format
-      # fmt 12.2.0 changes the meaning of fmt/core.h so it no longer includes
-      # fmt::format, so this upstream commit switches to the correct header.
-      url = "https://github.com/ROCm/rocm-systems/commit/e2f588592ecfb0653ed5b3078753186325adf70a.patch";
-      hash = "sha256-ip/s7tmUptcXMen3fyQJYKiZKwoe3SH0XqTVb0YBA7k=";
-      relative = "projects/rocprofiler-register";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     clang
