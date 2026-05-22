From: "Else, Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.tensorrt: mark insecure
Date: Fri, 22 May 2026 22:57:55 +0000
Message-ID: <523186.patch.2eaaf1713c80@nixpkgs.nixlore.dev>
In-Reply-To: <523186@nixpkgs.nixlore.dev>
References: <523186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523186/commits/2eaaf1713c808b6a88c63559147b27983d766adb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0015daf6f63118f98ef4bd287ed6bb66efe3f96)
---
 pkgs/development/cuda-modules/packages/tensorrt.nix | 8 +++++++-
 pkgs/top-level/release-cuda.nix                     | 3 +++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index 4bb18b625afc..db14dfca9a06 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -200,8 +200,14 @@ buildRedist (
       # the redistributables do. As such, we need to specify downloadPage manually.
       downloadPage = "https://developer.nvidia.com/downloads/compute/machine-learning/tensorrt";
       changelog = "https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/release-notes.html#release-notes";
-
       license = _cuda.lib.licenses.tensorrt;
+
+      knownVulnerabilities =
+        # https://github.com/NixOS/nixpkgs/issues/522570
+        # https://nvidia.custhelp.com/app/answers/detail/a_id/5836
+        lib.optionals (lib.versionOlder finalAttrs.version "10.16.1") [
+          "CVE-2026-24188: OOB write"
+        ];
     };
   }
 )
diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 9ca2ab7dc30f..9a0e1c809393 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -25,6 +25,9 @@ in
   nixpkgsArgs ? {
     config = {
       allowUnfreePredicate = cudaLib.allowUnfreeCudaPredicate;
+      # [CVE-2026-24188](https://github.com/NixOS/nixpkgs/issues/522570):
+      # OOB write
+      allowInsecurePredicate = p: lib.getName p == "tensorrt";
       "${variant}Support" = true;
       inHydra = true;
 
