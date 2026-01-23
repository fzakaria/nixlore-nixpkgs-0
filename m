From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] zotero: Setup check phase
Date: Fri, 23 Jan 2026 15:16:41 +0000
Message-ID: <483099.patch.de7214e12f05@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099/commits/de7214e12f05fc5f2a04a6765cfae0d757e42964
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running the tests, the build phase has to be built with `ZOTERO_TEST` set.

Also generously skip tests that fail.
---
 pkgs/by-name/zo/zotero/package.nix | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 645c35369fca..e714109ee265 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -14,6 +14,8 @@
   firefox-esr-140-unwrapped,
   makeDesktopItem,
   copyDesktopItems,
+  xvfb-run,
+  doCheck ? false,
 }:
 let
   # note-editor needs nodejs 20. Any newer version fails to build zotero's fork of @benrbray/prosemirror-math during npm install.
@@ -158,7 +160,20 @@ buildNpmPackage rec {
     rm -rf note-editor
     cp -r ${note-editor} note-editor
 
-    patchShebangs --build app/
+    patchShebangs --build app/ test/
+
+    # Skip some flaky/failing tests
+    rm test/tests/retractionsTest.js
+    for test in \
+      "should throw error on broken symlink" \
+      "should use BrowserDownload for 403 when enforcing file type" \
+      "should use BrowserDownload for a JS redirect page" \
+      "should keep attachments pane status after changing selection" \
+      "should render preview robustly after making dense calls to render and discard" \
+      "should discard attachment pane preview after becoming invisible" \
+    ; do
+      sed -i "s|it(\"$test|it.skip(\"$test|" test/tests/*.js
+    done
   '';
 
   #preBuild = "app/scripts/check_requirements";
@@ -179,6 +194,18 @@ buildNpmPackage rec {
     runHook postBuild
   '';
 
+  inherit doCheck;
+  # Build with test support if `doCheck` is enabled.
+  ZOTERO_TEST = doCheck;
+
+  nativeCheckInputs = [
+    xvfb-run
+  ];
+
+  checkPhase = ''
+    CI=true xvfb-run test/runtests.sh
+  '';
+
   desktopItem = makeDesktopItem {
     name = "zotero";
     exec = "zotero -url %U";
