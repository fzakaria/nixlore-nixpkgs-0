From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] doc/release-notes: document vapoursynth R74 changes
Date: Wed, 07 Oct 2026 07:01:10 +0000
Message-ID: <571200.patch.b54a4a189949@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/b54a4a1899497418554146ef35eae894c4431ac4
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f4d297a3d27f..bb1f58799153 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -35,6 +35,12 @@
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
+- VapourSynth has been updated from version R72 to R82.
+  This comes with a number of significant breaking changes regarding the build system and packaging of plugins.
+  As a consequence, `vapoursynth` and other top-level packages have been moved inside `python3Packages`.
+  Also, the previous method for creating a VapourSynth environment (`vapoursynth.withPlugins`) has been removed and replaced by the standard `python3.withPackages`, where the VapourSynth plugins and other programs (like `mpv`) are added as Python packages.
+  For more information, see the VapourSynth [R74 blog post](https://www.vapoursynth.com/2026/03/26/new-packaging-and-install-methods-in-r74/) and the [VapourSynth section](#sec-vapoursynth) of the Nixpkgs manual.
+
 - `hpx` has been updated from 1.11.0 to 2.0.0. C++20 is now required, `tag_invoke` customization has been removed, and HPX's senders/receivers implementation has been replaced by [stdexec](https://github.com/NVIDIA/stdexec). See the [upstream release notes](https://docs.hpx.dev/latest/html/releases/whats_new_2_0_0.html).
 
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
