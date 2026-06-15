From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/38] vimwiki-markdown: migrate to by-name
Date: Mon, 15 Jun 2026 15:53:07 +0000
Message-ID: <532002.patch.11938aa6d0ef@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/11938aa6d0efbba33b3b7e1d3b10b590fcd865e7
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ec02b3b4cc1a01c84d4c2e897b8c23158a9ded0)
---
 pkgs/by-name/vi/vimwiki-markdown/package.nix | 29 ++++++++++++++++++++
 pkgs/tools/misc/vimwiki-markdown/default.nix | 29 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/vi/vimwiki-markdown/package.nix
 delete mode 100644 pkgs/tools/misc/vimwiki-markdown/default.nix

diff --git a/pkgs/by-name/vi/vimwiki-markdown/package.nix b/pkgs/by-name/vi/vimwiki-markdown/package.nix
new file mode 100644
index 000000000000..f0214cacddbb
--- /dev/null
+++ b/pkgs/by-name/vi/vimwiki-markdown/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  version = "0.4.1";
+  format = "setuptools";
+  pname = "vimwiki-markdown";
+
+  src = fetchPypi {
+    inherit version pname;
+    hash = "sha256-hJl0OTE6kHucVGOxgOZBG0noYRfxma3yZSrUWEssLN4=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    markdown
+    pygments
+  ];
+
+  meta = {
+    description = "Vimwiki markdown plugin";
+    homepage = "https://github.com/WnP/vimwiki_markdown";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ seqizz ];
+    mainProgram = "vimwiki_markdown";
+  };
+}
diff --git a/pkgs/tools/misc/vimwiki-markdown/default.nix b/pkgs/tools/misc/vimwiki-markdown/default.nix
deleted file mode 100644
index f0214cacddbb..000000000000
--- a/pkgs/tools/misc/vimwiki-markdown/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-}:
-
-python3Packages.buildPythonApplication rec {
-  version = "0.4.1";
-  format = "setuptools";
-  pname = "vimwiki-markdown";
-
-  src = fetchPypi {
-    inherit version pname;
-    hash = "sha256-hJl0OTE6kHucVGOxgOZBG0noYRfxma3yZSrUWEssLN4=";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    markdown
-    pygments
-  ];
-
-  meta = {
-    description = "Vimwiki markdown plugin";
-    homepage = "https://github.com/WnP/vimwiki_markdown";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ seqizz ];
-    mainProgram = "vimwiki_markdown";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 658f13778c05..f4e4b06725fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3216,8 +3216,6 @@ with pkgs;
   vimpager = callPackage ../tools/misc/vimpager { };
   vimpager-latest = callPackage ../tools/misc/vimpager/latest.nix { };
 
-  vimwiki-markdown = callPackage ../tools/misc/vimwiki-markdown { };
-
   vkbasalt = callPackage ../tools/graphics/vkbasalt {
     vkbasalt32 = pkgsi686Linux.vkbasalt;
   };
