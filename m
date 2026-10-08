From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/release-notes: mention hyperfine 2.0.0 breaking changes
Date: Thu, 08 Oct 2026 05:00:04 +0000
Message-ID: <571609.patch.176c081bbc97@nixpkgs.nixlore.dev>
In-Reply-To: <571609@nixpkgs.nixlore.dev>
References: <571609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571609/commits/176c081bbc9762d87558b506e051666dff9a93da
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ca55c9aecfd4..756afb5272a0 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -35,6 +35,14 @@
 
 - `moon` has been updated to `2.x` and needs manual migration. See the [migration guide](https://moonrepo.dev/docs/migrate/2.0) for instructions.
 
+- `hyperfine` has been updated from 1.21.0 to 2.0.0, which contains several breaking changes:
+  - Benchmarked commands are now executed directly instead of through an intermediate shell. Pass `-S`/`--shell=default` to restore the previous behavior.
+  - The `--export-json` format has changed (schema version 2); tools consuming the exported JSON must be updated.
+  - `--time-unit`/`-u`, `--sort`, `--reference` and `--reference-name` have been removed. Units are now selected with `--metrics`, and the first command is always treated as the reference.
+  - The Markdown, AsciiDoc, org-mode and CSV export formats have changed.
+
+  See the [upstream changelog](https://github.com/sharkdp/hyperfine/blob/v2.0.0/CHANGELOG.md#v200) for details.
+
 - `yeswiki` has been updated from 4.4.2 to 4.6.7 and now requires PHP 8.3 or newer.
   The release also removes legacy JSONP endpoints and changes several security-sensitive operations from GET to POST with CSRF tokens.
   Review the upstream [4.6.7 release notes](https://github.com/YesWiki/yeswiki/releases/tag/v4.6.7) before upgrading custom themes or integrations.
