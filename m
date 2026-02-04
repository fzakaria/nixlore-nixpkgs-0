From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc/release-notes: Document `winePackages` reorg breakage
Date: Wed, 04 Feb 2026 18:04:52 +0000
Message-ID: <486997.patch.095438f9d796@nixpkgs.nixlore.dev>
In-Reply-To: <486997@nixpkgs.nixlore.dev>
References: <486997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486997/commits/095438f9d79603323da3a07dbab30c8cec4ef01e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This covers the breaking changes from the last two commits.
---
 nixos/doc/manual/release-notes/rl-2605.section.md | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index f88d88fe2ca0..a2cfee3fc79b 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -70,6 +70,21 @@
 
 - `opentrack`, `slushload`, `synthesia`, `vtfedit`, `winbox`, `wineasio`, and `yabridge` use wineWow64Packages instead of wineWowPackages as wine versions >= 11.0 have deprecated wineWowPackages. As such, the prefixes for these packages are NOT backwards compatible and need to be regenerated with potential for data loss.
 
+- `winePackages` has been restructured.
+
+  Previously, `winePackages` was parameterized by wine build (e.g., `wine32`, `wineWow64`),
+  and `wineWowPackages`, `wineWow64Packages`, etc. were separate package sets.
+  Now, `winePackages` contains all variants,
+  with each variant (e.g., `winePackages.stable`, `winePackages.full`) providing all builds as attributes (`.wine32`, `.wine64`, `.wineWow`, `.wineWow64`).
+  For example, `wineWowPackages.stable` should be replaced with `winePackages.stable.wineWow`.
+  The old `wineWowPackages`, `wineWow64Packages`, and `wine64Packages` are deprecated aliases that emit warnings.
+
+  The new structure is better because different releases may not support all the same builds.
+  For example, the recently-deprecated old "WoW" mode could be removed in newer versions entirely, but we would still want to expose it in older versions.
+
+  Additionally, the ability to `.override { wineBuild = "..."; wineRelease = "..."; }` has been removed;
+  use the new attribute structure to select the desired build and release directly.
+
 - `services.crabfit` was removed because its upstream packages are unmaintained and insecure.
 
 - `services.tandoor-recipes` now uses a sub-directory for media files by default starting with `26.05`. Existing setups should move media files out of the data directory and adjust `services.tandoor-recipes.extraConfig.MEDIA_ROOT` accordingly. See [Migrating media files for pre 26.05 installations](#module-services-tandoor-recipes-migrating-media).
