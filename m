From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/36] nixos/doc/manual/release-notes: note ROCm 10.1 update
Date: Wed, 14 Oct 2026 04:44:17 +0000
Message-ID: <573885.patch.c68c63994746@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/c68c6399474699a8b0d7095d060d649b846e9d8b
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document the rocmPackages 7.2.4 -> 10.1.0 bump as a backward
incompatibility: amdsmi 27 ABI, rocsparse/hipcub API removals, MIOpen
OpenCL backend dropped, LLVM 24 toolchain, and the loss of gfx900/gfx906
support in composable_kernel / MIOpen CK solvers / vllm. Point users who
need the old ROCm at the 26.05 stable channel.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../manual/release-notes/rl-2611.section.md   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2f59613ac859..2ab3963dda52 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -188,6 +188,25 @@
   authentication layer before exposing it to other users.
 - `services.autobrr.secretFile` has been removed, as autobrr no longer uses a session secret since version 1.82.0. Remove the option from your configuration.
 
+- `rocmPackages` has been updated from ROCm 7.2.4 to ROCm 10.1.0. AMD skipped
+  the 8.x and 9.x series. ROCm 10 breaks ABI and API:
+  `amdsmi` moves to the 27.0.0 ABI (`libamd_smi.so.27`, several clock/throttle
+  APIs removed), `rocsparse` drops `rocsparse_indextype_u16`, `hipcub` removes
+  its deprecated iterators and operators, and `miopen` drops its OpenCL backend.
+  Update out-of-tree packages that compile against `rocmPackages` for these
+  changes. The ROCm LLVM toolchain is now LLVM 24.
+
+  `rocmPackages.rocmlir` now builds from `ROCm/rocmlirTriton`, the rocMLIR
+  fork that AMDMIGraphX 10.1 pins, instead of `ROCm/rocMLIR`.
+
+  `rocmPackages.rocm-bandwidth-test` has been removed; upstream retired it.
+
+  `composable_kernel`, the `miopen` CK solvers, and `vllm` no longer support
+  `gfx900`/`gfx906` (Vega / MI25 / MI50 / Radeon VII) on ROCm 10.
+  `rocblas`/`hipblas`-only consumers such as `llama-cpp` and `ollama` still
+  build for those targets. To stay on ROCm 7.2.x, use the NixOS 26.05
+  stable channel.
+
 - Artalk has been updated to 2.10.0. Its default configuration and data
   directory discovery changed; see the [upstream migration
   guide](https://artalk.js.org/en/guide/releases/v2.10.0.html) when invoking
