From: "Konstanty Kowalewski" <konstanty@kszk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgedoc: add soft breaks setting
Date: Fri, 29 Aug 2025 08:06:34 +0000
Message-ID: <438162.patch.35acfb9a15c4@nixpkgs.nixlore.dev>
In-Reply-To: <438162@nixpkgs.nixlore.dev>
References: <438162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438162/commits/35acfb9a15c442ecf261fce1b11a0fdd32faa614
X-GitHub-Login: kowale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hedgedoc_soft_breaks_false_default.patch  | 22 +++++++++++++++++++
 pkgs/by-name/he/hedgedoc/package.nix          |  3 +++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/he/hedgedoc/hedgedoc_soft_breaks_false_default.patch

diff --git a/pkgs/by-name/he/hedgedoc/hedgedoc_soft_breaks_false_default.patch b/pkgs/by-name/he/hedgedoc/hedgedoc_soft_breaks_false_default.patch
new file mode 100644
index 000000000000..5402d7183f6b
--- /dev/null
+++ b/pkgs/by-name/he/hedgedoc/hedgedoc_soft_breaks_false_default.patch
@@ -0,0 +1,22 @@
+diff --git a/public/js/extra.js b/public/js/extra.js
+index d4d8ad7bf..ad631a822 100644
+--- a/public/js/extra.js
++++ b/public/js/extra.js
+@@ -187,7 +187,7 @@ export function isValidURL (str) {
+ export function parseMeta (md, edit, view, toc, tocAffix) {
+   let lang = null
+   let dir = null
+-  let breaks = true
++  let breaks = false
+   if (md && md.meta) {
+     const meta = md.meta
+     lang = meta.lang
+@@ -997,7 +997,7 @@ function highlightRender (code, lang) {
+ 
+ export const md = markdownit('default', {
+   html: true,
+-  breaks: true,
++  breaks: false,
+   langPrefix: '',
+   linkify: true,
+   typographer: true,
diff --git a/pkgs/by-name/he/hedgedoc/package.nix b/pkgs/by-name/he/hedgedoc/package.nix
index eae02d40d918..6196b574f389 100644
--- a/pkgs/by-name/he/hedgedoc/package.nix
+++ b/pkgs/by-name/he/hedgedoc/package.nix
@@ -10,6 +10,7 @@
   nixosTests,
   yarn-berry_4,
   writableTmpDirAsHomeHook,
+  enableSoftBreaks ? false,
 }:
 
 let
@@ -44,6 +45,8 @@ stdenv.mkDerivation {
     nodejs # for shebangs
   ];
 
+  patches = [ ] ++ (if enableSoftBreaks then [ ./hedgedoc_soft_breaks_false_default.patch ] else [ ]);
+
   buildPhase = ''
     runHook preBuild
 
