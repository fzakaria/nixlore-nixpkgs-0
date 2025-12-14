From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Sun, 14 Dec 2025 19:54:17 +0000
Message-ID: <470251.rc2617440635@nixpkgs.nixlore.dev>
In-Reply-To: <470251.rc2616427030@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.rc2616427030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2617440635
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -294,7 +366,49 @@ def normalized_name(self) -> str:
> [...]
> +        return f"{tag_part}-unstable-{date_str}"
> +
> +    @staticmethod
> +    def _strip_tag_prefix(tag: str) -> str:
> +        version_pattern = re.compile(
> +            r"^[a-zA-Z-]*"  # Optional prefix (v, V, release-, etc.)
> +            r"(\d+(?:\.\d+)*"  # Major.minor.patch - at least one number
> +            r"(?:-[a-zA-Z]+\d*)?)"  # Optional: -alpha, -beta, -rc1

If I just leverage their parse here's the diff that get changed vs custom regex. So maybe it's worth the simplification to just have a handful that don't version how i'd want because of weird prefixes 

```diff
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e1dc6871c7ec..46b46abf4611 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -165,7 +165,7 @@ final: prev: {
 
   Ionide-vim = buildVimPlugin {
     pname = "Ionide-vim";
-    version = "43-2-unstable-2025-05-11";
+    version = "0-unstable-2025-05-11";
     src = fetchFromGitHub {
       owner = "ionide";
       repo = "Ionide-vim";
@@ -1233,7 +1233,7 @@ final: prev: {
 
   auto-session = buildVimPlugin {
     pname = "auto-session";
-    version = "2.5.1-unstable-2025-10-30";
+    version = "0-unstable-2025-10-30";
     src = fetchFromGitHub {
       owner = "rmagatti";
       repo = "auto-session";
@@ -2235,7 +2235,7 @@ final: prev: {
 
   clever-f-vim = buildVimPlugin {
     pname = "clever-f.vim";
-    version = "1.7-unstable-2022-10-15";
+    version = "0-unstable-2022-10-15";
     src = fetchFromGitHub {
       owner = "rhysd";
       repo = "clever-f.vim";
@@ -5074,7 +5074,7 @@ final: prev: {
 
   far-vim = buildVimPlugin {
     pname = "far.vim";
-    version = "1-unstable-2024-05-14";
+    version = "0-unstable-2024-05-14";
     src = fetchFromGitHub {
       owner = "brooth";
       repo = "far.vim";
@@ -5661,7 +5661,7 @@ final: prev: {
 
   gentoo-syntax = buildVimPlugin {
     pname = "gentoo-syntax";
-    version = "20220220-unstable-2025-06-26";
+    version = "16-unstable-2025-06-26";
     src = fetchFromGitHub {
       owner = "gentoo";
       repo = "gentoo-syntax";
@@ -6025,7 +6025,7 @@ final: prev: {
 
   gruvbox = buildVimPlugin {
     pname = "gruvbox";
-    version = "3.0.1-rc-unstable-2025-04-20";
+    version = "3.0.1-rc.0-unstable-2025-04-20";
     src = fetchFromGitHub {
       owner = "morhetz";
       repo = "gruvbox";
@@ -7303,7 +7303,7 @@ final: prev: {
 
   latex-box = buildVimPlugin {
     pname = "latex-box";
-    version = "0.9.5-unstable-2015-06-01";
+    version = "0.9.5@1-unstable-2015-06-01";
     src = fetchFromGitHub {
       owner = "latex-box-team";
       repo = "latex-box";
@@ -8370,7 +8370,7 @@ final: prev: {
 
   mattn-calendar-vim = buildVimPlugin {
     pname = "mattn-calendar-vim";
-    version = "7-unstable-2022-02-10";
+    version = "0-unstable-2022-02-10";
     src = fetchFromGitHub {
       owner = "mattn";
       repo = "calendar-vim";
@@ -11363,7 +11363,7 @@ final: prev: {
 
   nvim-lint = buildVimPlugin {
     pname = "nvim-lint";
-    version = "05-unstable-2025-12-13";
+    version = "0-unstable-2025-12-13";
     src = fetchFromGitHub {
       owner = "mfussenegger";
       repo = "nvim-lint";
@@ -11480,7 +11480,7 @@ final: prev: {
 
   nvim-metals = buildVimPlugin {
     pname = "nvim-metals";
-    version = "0.10-unstable-2025-10-05";
+    version = "0.10.x-unstable-2025-10-05";
     src = fetchFromGitHub {
       owner = "scalameta";
       repo = "nvim-metals";
@@ -11909,7 +11909,7 @@ final: prev: {
 
   nvim-tree-lua = buildVimPlugin {
     pname = "nvim-tree.lua";
-    version = "1.14.0-unstable-2025-12-09";
+    version = "0-unstable-2025-12-09";
     src = fetchFromGitHub {
       owner = "nvim-tree";
       repo = "nvim-tree.lua";
@@ -12911,7 +12911,7 @@ final: prev: {
 
   pgsql-vim = buildVimPlugin {
     pname = "pgsql.vim";
-    version = "13.1-unstable-2021-12-08";
+    version = "2.3.1-unstable-2021-12-08";
     src = fetchFromGitHub {
       owner = "lifepillar";
       repo = "pgsql.vim";
@@ -13759,7 +13759,7 @@ final: prev: {
 
   rzls-nvim = buildVimPlugin {
     pname = "rzls.nvim";
-    version = "9-unstable-2025-12-04";
+    version = "0-unstable-2025-12-04";
     src = fetchFromGitHub {
       owner = "tris203";
       repo = "rzls.nvim";
@@ -15625,7 +15625,7 @@ final: prev: {
 
   tinted-vim = buildVimPlugin {
     pname = "tinted-vim";
-    version = "01-unstable-2025-12-11";
+    version = "0-unstable-2025-12-11";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-vim";
@@ -17331,7 +17331,7 @@ final: prev: {
 
   vim-clojure-static = buildVimPlugin {
     pname = "vim-clojure-static";
-    version = "011-unstable-2017-10-23";
+    version = "0-unstable-2017-10-23";
     src = fetchFromGitHub {
       owner = "guns";
       repo = "vim-clojure-static";
@@ -18384,7 +18384,7 @@ final: prev: {
 
   vim-git = buildVimPlugin {
     pname = "vim-git";
-    version = "7.4-unstable-2024-10-03";
+    version = "0-unstable-2024-10-03";
     src = fetchFromGitHub {
       owner = "tpope";
       repo = "vim-git";
@@ -20700,7 +20700,7 @@ final: prev: {
 
   vim-ruby = buildVimPlugin {
     pname = "vim-ruby";
-    version = "20220329-unstable-2025-04-28";
+    version = "0-unstable-2025-04-28";
     src = fetchFromGitHub {
       owner = "vim-ruby";
       repo = "vim-ruby";
@@ -21858,7 +21858,7 @@ final: prev: {
 
   vim-vue-plugin = buildVimPlugin {
     pname = "vim-vue-plugin";
-    version = "2021-unstable-2023-10-05";
+    version = "2021_03_29-unstable-2023-10-05";
     src = fetchFromGitHub {
       owner = "leafOfTree";
       repo = "vim-vue-plugin";
@@ -22366,7 +22366,7 @@ final: prev: {
 
   vscode-diff-nvim = buildVimPlugin {
     pname = "vscode-diff.nvim";
-    version = "2.0.0-next-unstable-2025-12-06";
+    version = "2.0.0-next.8-unstable-2025-12-06";
     src = fetchFromGitHub {
       owner = "esmuellert";
       repo = "vscode-diff.nvim";
```
