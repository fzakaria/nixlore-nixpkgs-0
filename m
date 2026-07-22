From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacs.pkgs.ghostel: rename vendored zig deps from deps to zigDeps
Date: Wed, 22 Jul 2026 13:09:45 +0000
Message-ID: <544551.patch.1724d46f5b24@nixpkgs.nixlore.dev>
In-Reply-To: <544551@nixpkgs.nixlore.dev>
References: <544551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544551/commits/1724d46f5b24f1dc5a6025814c6bdd1e8ae9fadd
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update knows[1] zigDeps so we can remove --custom-dep after the
renaming.

[1]: https://github.com/Mic92/nix-update/blob/cf68051e7b7e08de6c707484cdcd1a53feb48e05/nix_update/dependency_hashes.py#L230
---
 .../elisp-packages/manual-packages/ghostel/package.nix    | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
index 65ce4fe60a00..cf607e49a6fc 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -26,7 +26,7 @@ let
   module = stdenv.mkDerivation (finalAttrs: {
     inherit pname version src;
 
-    deps = zig.fetchDeps {
+    zigDeps = zig.fetchDeps {
       inherit (finalAttrs) src pname version;
       fetchAll = true;
       hash = "sha256-yrVgiofdmVjTGJ+PGPGRCc8gb/JcEca1uAzIoPgHHqU=";
@@ -49,7 +49,7 @@ let
     zigBuildFlags = finalAttrs.zigCheckFlags;
 
     postConfigure = ''
-      cp -rLT ${finalAttrs.deps} "$ZIG_GLOBAL_CACHE_DIR/p"
+      cp -rLT ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
       chmod -R u+w "$ZIG_GLOBAL_CACHE_DIR/p"
     '';
   });
@@ -69,10 +69,10 @@ melpaBuild {
   '';
 
   passthru = {
-    updateScript = nix-update-script { extraArgs = [ "--custom-dep=deps" ]; };
+    updateScript = nix-update-script { };
 
     inherit module;
-    inherit (module) deps;
+    inherit (module) zigDeps;
   };
 
   meta = {
