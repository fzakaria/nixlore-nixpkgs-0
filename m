From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rsync: fix pkgsStatic itemize test failure
Date: Fri, 28 Aug 2026 18:32:30 +0000
Message-ID: <557467.patch.cb20f068d63e@nixpkgs.nixlore.dev>
In-Reply-To: <557467@nixpkgs.nixlore.dev>
References: <557467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557467/commits/cb20f068d63efa29f3cd8566970e060bbc564b8c
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling (e.g. pkgsStatic), configure cannot run the
link()-hardlinks-symlinks probe and defaults to no. On Linux that
leaves hardlink_symlinks false while --copy-dest/--link-dest still
itemize identical symlinks with blank attribute flags, so
testsuite/itemize.test fails.

Set rsync_cv_can_hardlink_symlink=yes for Linux cross builds.

Resolves: #537437

Assisted-by: Grok (xAI)
(cherry picked from commit c1f215aff8fd0051618054f2324d3de844514a61)
Co-authored-by: lucasew <lucas59356@gmail.com>
Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/rs/rsync/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index 2a6cdd676a9f..4a067d7d21f2 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -85,6 +85,14 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64) [
     # fix `multiversioning needs 'ifunc' which is not supported on this target` error
     "--disable-roll-simd"
+  ]
+  # Linux can hard-link symlinks; configure defaults this check to "no" when
+  # cross-compiling (e.g. pkgsStatic) because it cannot run the probe.
+  # That leaves hardlink_symlinks false while itemize still reports identical
+  # --copy-dest/--link-dest symlinks with blank attribute flags, so
+  # testsuite/itemize.test fails (https://github.com/NixOS/nixpkgs/issues/537437).
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform != stdenv.buildPlatform) [
+    "rsync_cv_can_hardlink_symlink=yes"
   ];
 
   enableParallelBuilding = true;
