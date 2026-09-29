From: "Vinay Mehta" <14790730+vimeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mermaid-cli: 11.17.0 -> 12.0.0
Date: Tue, 29 Sep 2026 21:05:46 +0000
Message-ID: <568384.patch.7f2e9ee148b5@nixpkgs.nixlore.dev>
In-Reply-To: <568384@nixpkgs.nixlore.dev>
References: <568384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568384/commits/7f2e9ee148b5051168805c243fcd773287cda68e
X-GitHub-Login: vimeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the source and npm dependency hashes and document the breaking CLI
and rendering changes. Keep the existing Puppeteer dependency patch and
Chromium wrapper.

Changelog: https://github.com/mermaid-js/mermaid-cli/releases/tag/12.0.0

Assisted-by: Pi (OpenAI gpt-6-astra)
---
 doc/release-notes/rl-2611.section.md    | 9 +++++++++
 pkgs/by-name/me/mermaid-cli/package.nix | 6 +++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index b8fe1e754205..a8f18ee42583 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -64,6 +64,15 @@
 
 - `databricks-cli` has been updated from `0.290.2` to `1.x.x`, the first major release. OAuth tokens for interactive logins (`auth_type = databricks-cli`) are now stored in the OS-native secure store by default (Secret Service on Linux) instead of `~/.databricks/token-cache.json`; cached tokens from older versions are not migrated, so run `databricks auth login` once per profile after upgrading. To keep the previous file-backed storage, set `DATABRICKS_AUTH_STORAGE=plaintext` or add `auth_storage = plaintext` under `[__settings__]` in `~/.databrickscfg`. Additionally, the `vector_search_endpoints` DABs resource renamed `min_qps` to `target_qps` (and the `vector-search-endpoints` command renamed `--min-qps` to `--target-qps`). See the [upstream changelog](https://github.com/databricks/cli/blob/main/CHANGELOG.md) for details.
 
+- `mermaid-cli` has been updated to 12.0.0, which changes default diagram themes and layouts.
+  To keep the previous appearance, set `layout: dagre`, `theme: default`, and `look: classic` in the Mermaid configuration.
+  The `--width` and `--height` options have been replaced by `--size`.
+  The `--pdfFit` option has been removed: PDFs now fit the diagram by default; use `--pdf-paper-format=Letter` for the previous default paper size.
+  The `--iconPacks` option now requires locally installed packages; use `--iconPacksNamesAndUrls` for explicit icon pack URLs, including `file://` URLs.
+  Custom CSS passed through `--cssFile` now uses Mermaid's `themeCSS`.
+  SVG files embed fonts by default; use `--no-font-embed` to disable this.
+  See the [upstream release notes](https://github.com/mermaid-js/mermaid-cli/releases/tag/12.0.0) for details.
+
 - Gradle 7 has been removed because it is end-of-life. Please [upgrade to a newer version of Gradle](https://docs.gradle.org/current/userguide/upgrading_version_7.html).
 
 - `hurl` has been updated to `8.x.x` which has some breaking changes. See [upstream changelog](https://github.com/Orange-OpenSource/hurl/releases/tag/8.0.0) for details.
diff --git a/pkgs/by-name/me/mermaid-cli/package.nix b/pkgs/by-name/me/mermaid-cli/package.nix
index a4321bf3eb9f..1d7c111399b4 100644
--- a/pkgs/by-name/me/mermaid-cli/package.nix
+++ b/pkgs/by-name/me/mermaid-cli/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 let
-  version = "11.17.0";
+  version = "12.0.0";
 in
 buildNpmPackage {
   pname = "mermaid-cli";
@@ -17,14 +17,14 @@ buildNpmPackage {
     owner = "mermaid-js";
     repo = "mermaid-cli";
     rev = version;
-    hash = "sha256-Dujs0HNHVWOWlOhPkbAzooWrUqR1kNOdPUfe2f7rVLo=";
+    hash = "sha256-8CPcwqWz7A91Qyp9fpObv1m7K8H6A0c8UULjj1XlB+c=";
   };
 
   patches = [
     ./remove-puppeteer-from-dev-deps.patch # https://github.com/mermaid-js/mermaid-cli/issues/830
   ];
 
-  npmDepsHash = "sha256-6s1q+d6V/5hyjXZaAOzoLMFmQ1flKDH+YH5oOYTaoCo=";
+  npmDepsHash = "sha256-Y1w7oMGDUU7fNFijbjNbnlhY9nEMSR7ilNC3RnlLMaU=";
 
   env = {
     PUPPETEER_SKIP_DOWNLOAD = true;
