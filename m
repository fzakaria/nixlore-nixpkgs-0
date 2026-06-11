From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/rl-2611: mention vmTools `img` -> `kernelImage` rename and `kernelModules`
Date: Thu, 11 Jun 2026 15:24:21 +0000
Message-ID: <530764.patch.e3b9f1e866ed@nixpkgs.nixlore.dev>
In-Reply-To: <530764@nixpkgs.nixlore.dev>
References: <530764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530764/commits/e3b9f1e866edc0d8108a041f111acb45ace8e518
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5)
---
 doc/release-notes/rl-2611.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 20aa808653cd..6e038b1bc223 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -26,6 +26,10 @@
   - `linux-kernel.DTB` is available as the `buildDTBs` parameter and passthru attribute on the kernel builders.
   - `linux-kernel.{autoModules,preferBuiltin,extraConfig}` were already available as kernel builder parameters.
 
+- The `img` argument of `vmTools` has been renamed to `kernelImage`, as it collided with the top-level `img` package.
+  Additionally, the kernel module tree used inside the VM has been split out of the `kernel` argument into a new `kernelModules` argument (defaulting to `kernel`).
+  Callers that overrode `kernel` with a module tree (e.g. from `pkgs.aggregateModules`) to make extra modules available must now pass it via `kernelModules` instead, keeping `kernel` pointing at a bootable kernel derivation.
+
 - The ARMv5 Linux kernel build now uses a standard configuration and generates a standard compressed image instead of the deprecated legacy U‐Boot image format.
   `lib.systems.{examples,platforms}.{sheevaplug,pogoplug4}` have been unified into `lib.systems.examples.armv5tel-multiplatform`.
   Note that there is no official support for ARMv5 and it is not possible to build even a simple NixOS configuration out of the box.
