From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Sun, 18 Jan 2026 12:54:51 +0000
Message-ID: <480516.rc2702391867@nixpkgs.nixlore.dev>
In-Reply-To: <480516.patch.c9d3c1646321@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev> <480516.patch.c9d3c1646321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#discussion_r2702391867
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -17,11 +17,17 @@ let
> [...]
>      vimUtils.toVimPlugin (
>        runCommand "nvim-treesitter-queries-${language}"
>          {
> -          passthru = { inherit language; };
> +          passthru = {
> +            inherit language;
> +          }
> +          // lib.optionalAttrs (requires != [ ]) { dependencies = requires; };

Maybe rename `requires` to `dependencies` in `generated.nix`, so we wouldn't have to rename it later in `buildQueries`?

```nix
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 035dfaba1645..367faa2772dc 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -19,15 +19,12 @@ let
   buildQueries =
     {
       language,
-      requires ? [ ],
+      dependencies ? [ ],
     }:
     vimUtils.toVimPlugin (
       runCommand "nvim-treesitter-queries-${language}"
         {
-          passthru = {
-            inherit language;
-          }
-          // lib.optionalAttrs (requires != [ ]) { dependencies = requires; };
+          passthru = { inherit language dependencies; };
           meta.description = "Queries for ${language} from nvim-treesitter";
         }
         ''
```
