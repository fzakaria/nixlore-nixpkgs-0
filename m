From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp-{cuda,rocm,vulkan}: fix auto-update opt-out
Date: Tue, 06 Oct 2026 00:09:43 +0000
Message-ID: <570677.patch.36ed9364b053@nixpkgs.nixlore.dev>
In-Reply-To: <570677@nixpkgs.nixlore.dev>
References: <570677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570677/commits/36ed9364b05365f27a103ba4c5fd1bf181c6e267
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anchor meta.position in each flavor wrapper so nixpkgs-update sees
its opt-out comment instead of inspecting the shared llama-cpp
derivation. Follow the gpclient fix in 60f62af6ed62 and 344a3c2437fe.
---
 pkgs/by-name/ll/llama-cpp-cuda/package.nix   | 7 ++++++-
 pkgs/by-name/ll/llama-cpp-rocm/package.nix   | 7 ++++++-
 pkgs/by-name/ll/llama-cpp-vulkan/package.nix | 7 ++++++-
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp-cuda/package.nix b/pkgs/by-name/ll/llama-cpp-cuda/package.nix
index cc14340ee194..1256dfcc4fc1 100644
--- a/pkgs/by-name/ll/llama-cpp-cuda/package.nix
+++ b/pkgs/by-name/ll/llama-cpp-cuda/package.nix
@@ -1,4 +1,9 @@
 { llama-cpp }:
 
 # nixpkgs-update: no auto update
-llama-cpp.override { cudaSupport = true; }
+(llama-cpp.override { cudaSupport = true; }).overrideAttrs (oldAttrs: {
+  meta = oldAttrs.meta // {
+    # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
+    inherit (oldAttrs.meta) description;
+  };
+})
diff --git a/pkgs/by-name/ll/llama-cpp-rocm/package.nix b/pkgs/by-name/ll/llama-cpp-rocm/package.nix
index 66f02931f03c..543807435340 100644
--- a/pkgs/by-name/ll/llama-cpp-rocm/package.nix
+++ b/pkgs/by-name/ll/llama-cpp-rocm/package.nix
@@ -1,4 +1,9 @@
 { llama-cpp }:
 
 # nixpkgs-update: no auto update
-llama-cpp.override { rocmSupport = true; }
+(llama-cpp.override { rocmSupport = true; }).overrideAttrs (oldAttrs: {
+  meta = oldAttrs.meta // {
+    # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
+    inherit (oldAttrs.meta) description;
+  };
+})
diff --git a/pkgs/by-name/ll/llama-cpp-vulkan/package.nix b/pkgs/by-name/ll/llama-cpp-vulkan/package.nix
index 0b21eae5f0f2..5ea78ec3d416 100644
--- a/pkgs/by-name/ll/llama-cpp-vulkan/package.nix
+++ b/pkgs/by-name/ll/llama-cpp-vulkan/package.nix
@@ -1,4 +1,9 @@
 { llama-cpp }:
 
 # nixpkgs-update: no auto update
-llama-cpp.override { vulkanSupport = true; }
+(llama-cpp.override { vulkanSupport = true; }).overrideAttrs (oldAttrs: {
+  meta = oldAttrs.meta // {
+    # Re-anchor meta.position here so nixpkgs-update sees the opt-out above.
+    inherit (oldAttrs.meta) description;
+  };
+})
