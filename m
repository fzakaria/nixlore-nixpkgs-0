From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/rl-2705: mention nvtopPackages being replaced by nvtop
Date: Tue, 10 Nov 2026 15:50:59 +0000
Message-ID: <586196.patch.d6db0f3f1a01@nixpkgs.nixlore.dev>
In-Reply-To: <586196@nixpkgs.nixlore.dev>
References: <586196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586196/commits/d6db0f3f1a0110a060a99e335e6c3e1786b97d59
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 916ff604df1b..e98f6d49afe7 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -9,6 +9,11 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `nvtopPackages` has been replaced by a single `nvtop` package that supports all GPU families.
+  `nvtopPackages.full` and the per-family variants are now deprecated aliases of `nvtop`.
+  Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
+  The `cudaSupport` and `cudaPackages` arguments have been removed, as CUDA is no longer needed at build time.
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
