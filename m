From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] doc/release-notes: document omitted Nixpkgs 26.11 changes
Date: Wed, 02 Dec 2026 18:18:42 +0000
Message-ID: <596738.patch.974d4335b4a9@nixpkgs.nixlore.dev>
In-Reply-To: <596738@nixpkgs.nixlore.dev>
References: <596738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596738/commits/974d4335b4a94d277c728937ba140d66f1d94c39
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: I7b5d4b0344bd1dd0bcf6cbea634448ca6a6a6964
(cherry picked from commit 4a731db7ecb6630e75f925385351099c1a1e7f57)
---
 doc/release-notes/rl-2611.section.md | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index c6442ca62888..0d06257d12de 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -32,6 +32,12 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `octoprint` has been updated from 1.11.8 to 2.0.1. Use `octoprint serve` to start the server from the command line. OctoPrint 2 also removes deprecated plug-in APIs; check third-party plug-ins for compatibility before upgrading. See the [OctoPrint 2.0 release notes](https://github.com/OctoPrint/OctoPrint/releases/tag/2.0.0).
+
+- `matrix-tuwunel` has been updated from 1.9.4 to 2.0.0. Log filters that match `tuwunel_api` need to be updated for the new API crate names. Existing flat configuration keys still work. See the [Tuwunel 2.0 release notes](https://github.com/matrix-construct/tuwunel/releases/tag/v2.0.0-assets).
+
+- `ejs` has been updated from 3.1.10 to 7.0.2. Pass rendering options separately from template data, for example as the third argument to `ejs.render`. The CLI now rejects unknown options and requires the template filename before `name=value` arguments. See the [EJS 7 migration guide](https://github.com/mde/ejs/blob/f3385ed4164612d51635a1dcdb5b3bdd403b7ad9/notes/RELEASE_NOTES_v7.md#migration-guide).
+
 - `ccl` has been updated from 1.13 to [1.14](https://github.com/Clozure/ccl/releases/tag/v1.14), adding native support for `aarch64-linux` and `aarch64-darwin`.
   The heap image and FASL formats have changed on all platforms; existing FASL files must be recompiled.
 
@@ -556,6 +562,8 @@
 
 ### Breaking changes {#sec-nixpkgs-release-26.11-lib-breaking}
 
+- The deprecated `lib.fold` and `lib.lists.fold` aliases now throw an evaluation error. Use `lib.foldr` or `lib.lists.foldr` instead.
+
 - `fittrackee` 1.0.0 now requires postgres with postgis. The [upgrade guide](https://docs.fittrackee.org/en/upgrading-to-1.0.0.html) has steps to prepare for this upgrade.
 
 - `typescript` 7.0.2 now uses the Golang implementation. The [announcement document](https://devblogs.microsoft.com/typescript/announcing-typescript-7-0/) has information on what was changed.
