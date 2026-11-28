From: "glowcouch" <42631203+glowcouch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quarto: remove patch
Date: Sat, 28 Nov 2026 23:53:21 +0000
Message-ID: <594794.patch.7419e2ba48ea@nixpkgs.nixlore.dev>
In-Reply-To: <594794@nixpkgs.nixlore.dev>
References: <594794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594794/commits/7419e2ba48ea4a5f75ae2f5a81c6f670f8cd6200
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d4557f750cd10882f4b9196eedf4b7889259de7)
---
 pkgs/by-name/qu/quarto/package.nix      |  8 -----
 pkgs/by-name/qu/quarto/pandoc-3.7.patch | 45 -------------------------
 2 files changed, 53 deletions(-)
 delete mode 100644 pkgs/by-name/qu/quarto/pandoc-3.7.patch

diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index f31f844cbafc..30ecca6d5ea9 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -59,14 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
       or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
-  patches = [
-    (
-      # This patch should be dropped when pandoc updates to 3.8
-      assert lib.versionOlder pandoc.version "3.8";
-      ./pandoc-3.7.patch
-    )
-  ];
-
   # the macOS tarball unpacks flat instead of into a versioned directory
   sourceRoot = if stdenv.hostPlatform.isDarwin then "." else "quarto-${finalAttrs.version}";
 
diff --git a/pkgs/by-name/qu/quarto/pandoc-3.7.patch b/pkgs/by-name/qu/quarto/pandoc-3.7.patch
deleted file mode 100644
index d2c22b1ae045..000000000000
--- a/pkgs/by-name/qu/quarto/pandoc-3.7.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff --git a/bin/quarto.js b/bin/quarto.js
-index b68ea22..18781d7 100644
---- a/bin/quarto.js
-+++ b/bin/quarto.js
-@@ -19487,7 +19487,7 @@ var init_constants6 = __esm({
-     kPaperSize = "papersize";
-     kLogFile = "log-file";
-     kHighlightStyle = "highlight-style";
--    kSyntaxHighlighting = "syntax-highlighting";
-+    kSyntaxHighlighting = "highlight-style";
-     kDefaultImageExtension = "default-image-extension";
-     kLogo = "logo";
-     kLinkColor = "linkcolor";
-@@ -143675,7 +143675,7 @@ async function textPreviewHtml(file, req) {
-   const cmd = [pandocBinaryPath()];
-   cmd.push("--to", "html");
-   cmd.push(
--    "--syntax-highlighting",
-+    "--highlight-style",
-     textHighlightThemePath("atom-one", darkMode ? "dark" : "light")
-   );
-   cmd.push("--standalone");
-@@ -143746,7 +143746,7 @@ ${jsInit}`;
-     cmd.push("--lua-filter");
-     cmd.push(filter3);
-     if (highlightPath) {
--      cmd.push("--syntax-highlighting");
-+      cmd.push("--highlight-style");
-       cmd.push(highlightPath);
-     }
-     cmd.push("--mathjax");
-diff --git a/share/filters/modules/jog.lua b/share/filters/modules/jog.lua
-index a354757..00d48c3 100644
---- a/share/filters/modules/jog.lua
-+++ b/share/filters/modules/jog.lua
-@@ -115,6 +115,9 @@ local function recurse (element, tp, jogger)
-     end
-   elseif tp == 'Row' or tp == 'pandoc Row' then
-     element.cells    = jogger(element.cells)
-+  elseif tp == 'pandoc TableBody' or tp == 'TableBody' then
-+    element.head = jogger(element.head)
-+    element.body = jogger(element.body)
-   elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or
-          tp == 'TableHead' or tp == 'TableFoot' then
-     element.rows    = jogger(element.rows)
