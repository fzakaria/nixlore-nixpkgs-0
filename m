From: "Jack Boykin" <jtboykin.jb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basedpyright: delete node_modules dev tooling on install
Date: Wed, 23 Sep 2026 10:32:39 +0000
Message-ID: <566137.patch.e11ee49b3aba@nixpkgs.nixlore.dev>
In-Reply-To: <566137@nixpkgs.nixlore.dev>
References: <566137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566137/commits/e11ee49b3abab39abec29683f841ad00dfa29bf6
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ba/basedpyright/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
index be04a3cc04a8..58cba2177958 100644
--- a/pkgs/by-name/ba/basedpyright/package.nix
+++ b/pkgs/by-name/ba/basedpyright/package.nix
@@ -47,10 +47,9 @@ buildNpmPackage rec {
   postInstall = ''
     mv "$out/bin/pyright" "$out/bin/basedpyright"
     mv "$out/bin/pyright-langserver" "$out/bin/basedpyright-langserver"
-    # Remove dangling symlinks created during installation (remove -delete to just see the files, or -print '%l\n' to see the target
-    find -L $out -type l -print -delete
-    # Remove native module build artifacts that reference nodejs source
-    rm -rf "$out/lib/node_modules/pyright-root/node_modules/keytar/build"
+    # dist/ is a bundle whose only non-builtin require is the optional, darwin-only fsevents;
+    # the rest of node_modules is monorepo tooling that npm prune leaves behind
+    find "$out/lib/node_modules/pyright-root/node_modules" -mindepth 1 -maxdepth 1 ! -name fsevents -exec rm -rf {} +
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
