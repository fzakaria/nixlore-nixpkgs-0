From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrfs-assistant: 2.2 -> 2.3.1
Date: Fri, 28 Aug 2026 01:19:54 +0000
Message-ID: <557216.patch.8a463ab3337a@nixpkgs.nixlore.dev>
In-Reply-To: <557216@nixpkgs.nixlore.dev>
References: <557216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557216/commits/8a463ab3337a1865255fb832b8ca453422428195
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the post-release fix for unprivileged CLI crashes.
Use the store path for the new translation catalogs.
---
 pkgs/by-name/bt/btrfs-assistant/package.nix | 25 +++++++++++----------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/bt/btrfs-assistant/package.nix b/pkgs/by-name/bt/btrfs-assistant/package.nix
index 4cf16cea93b7..d30e76613ecd 100644
--- a/pkgs/by-name/bt/btrfs-assistant/package.nix
+++ b/pkgs/by-name/bt/btrfs-assistant/package.nix
@@ -17,21 +17,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "btrfs-assistant";
-  version = "2.2";
+  version = "2.3.1";
 
   src = fetchFromGitLab {
     owner = "btrfs-assistant";
     repo = "btrfs-assistant";
     rev = finalAttrs.version;
-    hash = "sha256-hFWYT+YIgnqBigpPkGdsLj6rcg4CjJffAyXlR23QP0Y=";
+    hash = "sha256-sjqLmpiLdoV9wUxNqeBTzw4gkj5o0/guXzqp1uYhYnA=";
   };
 
   patches = [
-    # Disable -Werror
-    # https://gitlab.com/btrfs-assistant/btrfs-assistant/-/issues/134
+    # Avoid unprivileged crashes before command-line arguments are processed.
+    # https://gitlab.com/btrfs-assistant/btrfs-assistant/-/merge_requests/98
     (fetchpatch {
-      url = "https://gitlab.com/btrfs-assistant/btrfs-assistant/-/commit/edc0a13bac5189a1a910f5adab01b2d5b60c76f6.diff";
-      hash = "sha256-kGyp5OaSGk4OvhtyNSygJEW+wAJksK8opxtLPbhA+10=";
+      url = "https://gitlab.com/btrfs-assistant/btrfs-assistant/-/commit/5fb306c7871e5be63a8adf6fbce31c50fce7512b.diff";
+      hash = "sha256-JU9l611OoSOqKMI1cGRoFY9rnf1MC58DeMnI5vmAhKo=";
     })
   ];
 
@@ -39,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     git
     pkg-config
+    qt6.qttools
     qt6.wrapQtAppsHook
   ];
 
@@ -47,21 +48,18 @@ stdenv.mkDerivation (finalAttrs: {
     coreutils
     qt6.qtbase
     qt6.qtsvg
-    qt6.qttools
     qt6.qtwayland
     util-linux
   ]
   ++ lib.optionals enableSnapper [ snapper ];
 
-  prePatch = lib.optionalString enableSnapper ''
-    substituteInPlace src/main.cpp \
-      --replace-fail '/usr/bin/snapper' "${lib.getExe snapper}"
-  '';
-
   postPatch = ''
     substituteInPlace src/org.btrfs-assistant.pkexec.policy \
       --replace-fail '/usr/bin' "$out/bin"
 
+    substituteInPlace src/main.cpp \
+      --replace-fail '/usr/share/btrfs-assistant/translations' "$out/share/btrfs-assistant/translations"
+
     substituteInPlace src/btrfs-assistant \
       --replace-fail 'btrfs-assistant-bin' "$out/bin/btrfs-assistant-bin"
 
@@ -69,6 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'btrfs-assistant' "$out/bin/btrfs-assistant"
   ''
   + lib.optionalString enableSnapper ''
+    substituteInPlace src/main.cpp \
+      --replace-fail '/usr/bin/snapper' "${lib.getExe snapper}"
+
     substituteInPlace src/btrfs-assistant.conf \
       --replace-fail '/usr/bin/snapper' "${lib.getExe snapper}"
   '';
