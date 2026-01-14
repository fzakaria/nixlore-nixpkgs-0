From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.grammarToPlugin: add pname and version and derive name from them
Date: Wed, 14 Jan 2026 19:54:29 +0000
Message-ID: <479780.rc2691836350@nixpkgs.nixlore.dev>
In-Reply-To: <479780.patch.575f39e237f3@nixpkgs.nixlore.dev>
References: <479780@nixpkgs.nixlore.dev> <479780.patch.575f39e237f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479780#discussion_r2691836350
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -314,8 +314,10 @@ let
>        in
>  
>        (toVimPlugin (
> -        stdenv.mkDerivation {
> -          name = "nvim-treesitter-grammar-${name}";
> +        stdenv.mkDerivation (finalAttrs: {
> +          name = "${finalAttrs.pname}-${finalAttrs.version}";

We should instead add support for pname to `toVimPlugin`

```patch
diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index afbb1b82cd2b..b00baa3ab6ca 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -315,7 +315,6 @@ let
 
       (toVimPlugin (
         stdenv.mkDerivation (finalAttrs: {
-          name = "${finalAttrs.pname}-${finalAttrs.version}";
           pname = "nvim-treesitter-grammar-${name}";
           inherit (grammar) version;
 
diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
index 4d9f11b9b937..6fd6c0f87413 100644
--- a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
@@ -494,8 +494,11 @@ rec {
 
   toVimPlugin =
     drv:
+    let
+      drv-name = drv.name or "${drv.pname}-${drv.version}";
+    in
     drv.overrideAttrs (oldAttrs: {
-      name = "vimplugin-${oldAttrs.name}";
+      name = "vimplugin-${drv-name}";
       # dont move the "doc" folder since vim expects it
       forceShare = [
         "man"
```

I am surprised that there is no function in `lib` for the `drv-name` variable.
