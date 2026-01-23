From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] multiple-outputs.sh: move gi-docgen docs in _multioutDocs
Date: Fri, 23 Jan 2026 01:25:26 +0000
Message-ID: <482888.patch.ba8ff09b2d28@nixpkgs.nixlore.dev>
In-Reply-To: <482888@nixpkgs.nixlore.dev>
References: <482888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482888/commits/ba8ff09b2d283485574d211e87f784abc3e94ef7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improved over the original suggestion made in #187042 : Use a function
local variable `docgenPath` for this task, and use a `-printf` argument
for `find` which makes the iteration conciser.

Co-Authored-By: Doron Behar <doron.behar@gmail.com>
---
 doc/release-notes/rl-2705.section.md               | 11 +++++++++++
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 12 ++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 978267380830..81405c447670 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -49,6 +49,17 @@
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
+- `multiple-outputs.sh`, used by `stdenv.mkDerivation`, now automatically moves `*devhelp*` files to `devdoc` output if needed. This makes the following common `postFixup` not needed.
+
+```nix
+{
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+}
+```
+
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index b744550ea350..f2a010f6feaa 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -154,6 +154,18 @@ _multioutDocs() {
 
     moveToOutput share/info "${!outputInfo}"
     moveToOutput share/doc "${!outputDoc}"
+
+    # Move gi-docgen-generated Devhelp docs to devdoc.
+    local docgenPath
+    for output in $(getAllOutputNames); do
+        if [ -d "${!output}/share/doc" ]; then
+            find ${!output}/share/doc -mindepth 2 -type f -name '*devhelp*' -printf '%P\0' |\
+                while IFS= read -r -d $'\0' docgenPath; do
+                moveToOutput "share/doc/$(dirname "$docgenPath")" "${!outputDevdoc}"
+            done
+        fi
+    done
+
     moveToOutput share/gtk-doc "${!outputDevdoc}"
     moveToOutput share/devhelp/books "${!outputDevdoc}"
 
