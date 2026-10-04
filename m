From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/35] _cuda.db: add Rubin (10.7)
Date: Sun, 04 Oct 2026 14:25:00 +0000
Message-ID: <570160.patch.26cb0fe8ddf8@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/26cb0fe8ddf89e7a52415234452efceea1caf62a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUDA 13.4 (PTX ISA 9.4) adds support for sm_107, sm_107a, and sm_107f, which
correspond to the NVIDIA Rubin GPU architecture.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/_cuda/db/bootstrap/cuda.nix   | 18 ++++++++++++++++++
 .../cuda-modules/_cuda/db/default.nix          | 14 ++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix
index 4157dc9ddf65..82e762eff792 100644
--- a/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix
@@ -286,6 +286,24 @@
           minCudaMajorMinorVersion = "12.9";
         };
 
+        # NVIDIA Rubin
+        # https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html
+        # https://docs.nvidia.com/cuda/parallel-thread-execution/#ptx-isa-version-9-4
+        "10.7" = {
+          archName = "Rubin";
+          minCudaMajorMinorVersion = "13.4";
+        };
+
+        "10.7a" = {
+          archName = "Rubin";
+          minCudaMajorMinorVersion = "13.4";
+        };
+
+        "10.7f" = {
+          archName = "Rubin";
+          minCudaMajorMinorVersion = "13.4";
+        };
+
         # NVIDIA Jetson Thor Blackwell, T4000, T5000 (CUDA 13.0+)
         "11.0" = {
           archName = "Blackwell";
diff --git a/pkgs/development/cuda-modules/_cuda/db/default.nix b/pkgs/development/cuda-modules/_cuda/db/default.nix
index e6d404102aab..0b25cf07d54e 100644
--- a/pkgs/development/cuda-modules/_cuda/db/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/db/default.nix
@@ -23,6 +23,8 @@ bootstrapData
 
     ```
     allSortedCudaCapabilities = [
+      "3.5"
+      "3.7"
       "5.0"
       "5.2"
       "6.0"
@@ -45,6 +47,18 @@ bootstrapData
       "10.3"
       "10.3a"
       "10.3f"
+      "10.7"
+      "10.7a"
+      "10.7f"
+      "11.0"
+      "11.0a"
+      "11.0f"
+      "12.0"
+      "12.0a"
+      "12.0f"
+      "12.1"
+      "12.1a"
+      "12.1f"
     ];
     ```
   */
