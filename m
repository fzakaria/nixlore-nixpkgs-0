From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quarto: 1.10.18 -> 1.11.9; add ulysseszhan to maintainers
Date: Sun, 29 Nov 2026 06:26:04 +0000
Message-ID: <594912.patch.ab01d6cd392c@nixpkgs.nixlore.dev>
In-Reply-To: <594912@nixpkgs.nixlore.dev>
References: <594912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594912/commits/ab01d6cd392cc7aaacc91afb570637d85dfcb254
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/qu/quarto/package.nix      | 17 +++-------
 pkgs/by-name/qu/quarto/pandoc-3.7.patch | 45 -------------------------
 2 files changed, 5 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/qu/quarto/pandoc-3.7.patch

diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index f31f844cbafc..de3489db84bd 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -53,20 +53,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "quarto";
-  version = "1.10.18";
+  version = "1.11.9";
 
   src =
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
 
@@ -169,16 +161,16 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       x86_64-linux = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-amd64.tar.gz";
-        hash = "sha256-r60HG1vSLALy0wBpV0MYnTZQ4FN6Uwc+ZUtjDP8rDHM=";
+        hash = "sha256-nQN7qjs4/6xyF+3KHS5TdgsPq01XSSIHQKMgVuA6FTA=";
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-arm64.tar.gz";
-        hash = "sha256-9qB99o4lMwtd809l099mvKYFrM47gwxZOljpGITUz2w=";
+        hash = "sha256-ipbaiQJsjLoPwmB/YtmYNuroxbZUZbXUdq8W9UwQ0ZE=";
       };
       # the macOS asset is a universal binary carrying both architectures
       aarch64-darwin = fetchurl {
         url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-macos.tar.gz";
-        hash = "sha256-3danGp4ESKsV+2VbxYnhHLZYmiSOw1zNf39EE3UxaI4=";
+        hash = "sha256-n8JIgfY3YS2A7b8W1i8BAB/HlFqaDGrCRxmQApAeCm0=";
       };
     };
 
@@ -233,6 +225,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       mrtarantoga
+      ulysseszhan
     ];
     platforms = builtins.attrNames finalAttrs.passthru.sources;
     sourceProvenance = with lib.sourceTypes; [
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
