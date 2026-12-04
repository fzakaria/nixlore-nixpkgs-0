From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "multiple-outputs.sh: move gi-docgen docs in _multioutDocs"
Date: Fri, 04 Dec 2026 21:10:00 +0000
Message-ID: <597658.patch.51596393d533@nixpkgs.nixlore.dev>
In-Reply-To: <597658@nixpkgs.nixlore.dev>
References: <597658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597658/commits/51596393d5338913543d0bf1afc40bc82d44d44e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ba8ff09b2d283485574d211e87f784abc3e94ef7.
---
 doc/release-notes/rl-2705.section.md               | 11 -----------
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 12 ------------
 2 files changed, 23 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 01f29fa58c7f..138deded0fc0 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -60,17 +60,6 @@
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
-- `multiple-outputs.sh`, used by `stdenv.mkDerivation`, now automatically moves `*devhelp*` files to `devdoc` output if needed. This makes the following common `postFixup` not needed.
-
-```nix
-{
-  postFixup = ''
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    moveToOutput "share/doc" "$devdoc"
-  '';
-}
-```
-
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index f2a010f6feaa..b744550ea350 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -154,18 +154,6 @@ _multioutDocs() {
 
     moveToOutput share/info "${!outputInfo}"
     moveToOutput share/doc "${!outputDoc}"
-
-    # Move gi-docgen-generated Devhelp docs to devdoc.
-    local docgenPath
-    for output in $(getAllOutputNames); do
-        if [ -d "${!output}/share/doc" ]; then
-            find ${!output}/share/doc -mindepth 2 -type f -name '*devhelp*' -printf '%P\0' |\
-                while IFS= read -r -d $'\0' docgenPath; do
-                moveToOutput "share/doc/$(dirname "$docgenPath")" "${!outputDevdoc}"
-            done
-        fi
-    done
-
     moveToOutput share/gtk-doc "${!outputDevdoc}"
     moveToOutput share/devhelp/books "${!outputDevdoc}"
 
