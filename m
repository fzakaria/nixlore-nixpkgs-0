From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] tree-sitter-grammars: unstable 2026-04-28 updates
Date: Tue, 28 Apr 2026 13:48:03 +0000
Message-ID: <514242.r4189348991@nixpkgs.nixlore.dev>
In-Reply-To: <514242@nixpkgs.nixlore.dev>
References: <514242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514242#pullrequestreview-4189348991
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`helix` fails to build with this, please create a commit with these changes:
```
diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index 31cdf7cb13ab..1f42ab8959fd 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -13,27 +13,21 @@
       tree-sitter-beancount = prev.tree-sitter-beancount.override {
         excludeBrokenTreeSitterJson = false;
       };
-      tree-sitter-dart = prev.tree-sitter-dart.overrideAttrs {
-        patches = [ ];
-      };
       tree-sitter-glimmer = prev.tree-sitter-glimmer.override {
         excludeBrokenTreeSitterJson = false;
       };
+      tree-sitter-git-rebase = prev.tree-sitter-git-rebase.overrideAttrs {
+        dontPatch = true;
+      };
       tree-sitter-janet-simple = prev.tree-sitter-janet-simple.override {
         excludeBrokenTreeSitterJson = false;
       };
-      tree-sitter-latex = prev.tree-sitter-latex.override {
-        generate = false;
-      };
       tree-sitter-qmljs = prev.tree-sitter-qmljs.overrideAttrs {
         dontCheckForBrokenSymlinks = true;
       };
       tree-sitter-sql = prev.tree-sitter-sql.override {
         generate = false;
       };
-      tree-sitter-tlaplus = prev.tree-sitter-tlaplus.overrideAttrs {
-        patches = [ ];
-      };
     }
   ),
 }:
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514242`
Commit: `63048850716e071f2fd6ab4333772a355a7aaa37`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- evil-helix
- helix
- steelix

  :white_check_mark: 86 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint
- python313Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python313Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python313Packages.tree-sitter-grammars.tree-sitter-cel
- python313Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python313Packages.tree-sitter-grammars.tree-sitter-dart
- python313Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python313Packages.tree-sitter-grammars.tree-sitter-fga
- python313Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python313Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python313Packages.tree-sitter-grammars.tree-sitter-groovy
- python313Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python313Packages.tree-sitter-grammars.tree-sitter-ledger
- python313Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python313Packages.tree-sitter-grammars.tree-sitter-llvm
- python313Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mail
- python313Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python313Packages.tree-sitter-grammars.tree-sitter-mojo
- python313Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python313Packages.tree-sitter-grammars.tree-sitter-nu
- python313Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python313Packages.tree-sitter-grammars.tree-sitter-razor
- python313Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python313Packages.tree-sitter-grammars.tree-sitter-rego
- python313Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-typespec
- python313Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python313Packages.tree-sitter-grammars.tree-sitter-vento
- python313Packages.tree-sitter-grammars.tree-sitter-vento.dist
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint
- python314Packages.tree-sitter-grammars.tree-sitter-blueprint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile
- python314Packages.tree-sitter-grammars.tree-sitter-caddyfile.dist
- python314Packages.tree-sitter-grammars.tree-sitter-cel
- python314Packages.tree-sitter-grammars.tree-sitter-cel.dist
- python314Packages.tree-sitter-grammars.tree-sitter-dart
- python314Packages.tree-sitter-grammars.tree-sitter-dart.dist
- python314Packages.tree-sitter-grammars.tree-sitter-fga
- python314Packages.tree-sitter-grammars.tree-sitter-fga.dist
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase
- python314Packages.tree-sitter-grammars.tree-sitter-git-rebase.dist
- python314Packages.tree-sitter-grammars.tree-sitter-groovy
- python314Packages.tree-sitter-grammars.tree-sitter-groovy.dist
- python314Packages.tree-sitter-grammars.tree-sitter-ledger
- python314Packages.tree-sitter-grammars.tree-sitter-ledger.dist
- python314Packages.tree-sitter-grammars.tree-sitter-llvm
- python314Packages.tree-sitter-grammars.tree-sitter-llvm.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mail
- python314Packages.tree-sitter-grammars.tree-sitter-mail.dist
- python314Packages.tree-sitter-grammars.tree-sitter-mojo
- python314Packages.tree-sitter-grammars.tree-sitter-mojo.dist
- python314Packages.tree-sitter-grammars.tree-sitter-nu
- python314Packages.tree-sitter-grammars.tree-sitter-nu.dist
- python314Packages.tree-sitter-grammars.tree-sitter-razor
- python314Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python314Packages.tree-sitter-grammars.tree-sitter-rego
- python314Packages.tree-sitter-grammars.tree-sitter-rego.dist
- python314Packages.tree-sitter-grammars.tree-sitter-slint
- python314Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python314Packages.tree-sitter-grammars.tree-sitter-typespec
- python314Packages.tree-sitter-grammars.tree-sitter-typespec.dist
- python314Packages.tree-sitter-grammars.tree-sitter-vento
- python314Packages.tree-sitter-grammars.tree-sitter-vento.dist
- tree-sitter-grammars.tree-sitter-blueprint
- tree-sitter-grammars.tree-sitter-caddyfile
- tree-sitter-grammars.tree-sitter-cel
- tree-sitter-grammars.tree-sitter-dart
- tree-sitter-grammars.tree-sitter-fga
- tree-sitter-grammars.tree-sitter-git-rebase
- tree-sitter-grammars.tree-sitter-groovy
- tree-sitter-grammars.tree-sitter-ledger
- tree-sitter-grammars.tree-sitter-llvm
- tree-sitter-grammars.tree-sitter-mail
- tree-sitter-grammars.tree-sitter-mojo
- tree-sitter-grammars.tree-sitter-nu
- tree-sitter-grammars.tree-sitter-razor
- tree-sitter-grammars.tree-sitter-rego
- tree-sitter-grammars.tree-sitter-slint
- tree-sitter-grammars.tree-sitter-typespec
- tree-sitter-grammars.tree-sitter-vento
