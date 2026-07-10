From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vscode-extensions.jacobdufault.fuzzy-search: init at 0.0.3
Date: Fri, 10 Jul 2026 17:26:11 +0000
Message-ID: <540448.patch.48c96f13a9c6@nixpkgs.nixlore.dev>
In-Reply-To: <540448@nixpkgs.nixlore.dev>
References: <540448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540448/commits/48c96f13a9c66ab491f93933f649563ce398bb3b
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>

vscode-extensions.jacobdufault.fuzzy-search: init at 0.0.3

Signed-off-by: AlexAntonik <antonikavv@gmail.com>

fmt

vscode-extensions.jacobdufault.fuzzy-search: init at 0.0.3

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 maintainers/maintainer-list.nix               | 12 +++++------
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../jacobdufault.fuzzy-search/default.nix     | 21 +++++++++++++++++++
 3 files changed, 29 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/jacobdufault.fuzzy-search/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 765541b649a3..e236c938ea67 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1251,12 +1251,6 @@
     githubId = 12470950;
     name = "AN";
   };
-  AlexAntonik = {
-    email = "antonikavv@gmail.com";
-    github = "AlexAntonik";
-    githubId = 55547934;
-    name = "Alex Antonik";
-  };
   ALEX11BR = {
     email = "alexioanpopa11@gmail.com";
     github = "ALEX11BR";
@@ -1290,6 +1284,12 @@
     name = "Alexandru Tocar";
     keys = [ { fingerprint = "B617 DD24 3AB0 2E3F 2E67  DBFD 1305 2A85 D7A4 2AA4"; } ];
   };
+  AlexAntonik = {
+    email = "antonikavv@gmail.com";
+    github = "AlexAntonik";
+    githubId = 55547934;
+    name = "Alex Antonik";
+  };
   alexarice = {
     email = "alexrice999@hotmail.co.uk";
     github = "alexarice";
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 27bc313a6e45..411c38472617 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2451,6 +2451,8 @@ let
 
       jackmacwindows.craftos-pc = callPackage ./jackmacwindows.craftos-pc { };
 
+      jacobdufault.fuzzy-search = callPackage ./jacobdufault.fuzzy-search { };
+
       jakestanger.corn = callPackage ./jakestanger.corn { };
 
       james-yu.latex-workshop = callPackage ./james-yu.latex-workshop { };
diff --git a/pkgs/applications/editors/vscode/extensions/jacobdufault.fuzzy-search/default.nix b/pkgs/applications/editors/vscode/extensions/jacobdufault.fuzzy-search/default.nix
new file mode 100644
index 000000000000..ca91a9ea3754
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/jacobdufault.fuzzy-search/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "fuzzy-search";
+    publisher = "jacobdufault";
+    version = "0.0.3";
+    hash = "sha256-oN1SzXypjpKOTUzPbLCTC+H3I/40LMVdjbW3T5gib0M=";
+  };
+
+  meta = {
+    description = "Provides a fuzzy search using the quick pick window of the current text document.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=jacobdufault.fuzzy-search";
+    homepage = "https://github.com/jacobdufault/vscode-fuzzy-search";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ AlexAntonik ];
+  };
+}
