From: "yuanw" <me@yuanwang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.emacs-application-framework: use xdotool when available
Date: Fri, 29 Aug 2025 15:11:29 +0000
Message-ID: <438289.patch.0c50579dfcbf@nixpkgs.nixlore.dev>
In-Reply-To: <438289@nixpkgs.nixlore.dev>
References: <438289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438289/commits/0c50579dfcbf343378ce3d1adffec032792c4f76
X-GitHub-Login: yuanw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs-application-framework/default.nix       | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
index 26d1bbe7a98f..9745dde2205a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
@@ -1,5 +1,6 @@
 {
   # Basic
+  stdenv,
   lib,
   melpaBuild,
   fetchFromGitHub,
@@ -42,12 +43,14 @@ let
   pythonEnv = python3.withPackages pythonPkgs;
 
   otherPackageLists = [
-    [
-      git
-      nodejs
-      wmctrl
-      xdotool
-    ]
+    (
+      [
+        git
+        nodejs
+        wmctrl
+      ]
+      ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform xdotool) [ xdotool ]
+    )
   ]
   ++ appOtherDeps;
   otherPkgs = builtins.concatLists (otherPackageLists);
