From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/43] vimwiki-markdown: migrate to by-name
Date: Mon, 11 May 2026 22:15:49 +0000
Message-ID: <519173.patch.4f32d8edad1a@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/4f32d8edad1aca72c6df173694b9c91d33c32979
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimwiki-markdown/package.nix | 29 ++++++++++++++++++
 pkgs/tools/misc/vimwiki-markdown/default.nix | 31 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 29 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/vi/vimwiki-markdown/package.nix
 delete mode 100644 pkgs/tools/misc/vimwiki-markdown/default.nix

diff --git a/pkgs/by-name/vi/vimwiki-markdown/package.nix b/pkgs/by-name/vi/vimwiki-markdown/package.nix
new file mode 100644
index 000000000000..351c983ffed8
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
+  propagatedBuildInputs = [
+    python3Packages.markdown
+    python3Packages.pygments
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
index 00cf23aa9b36..000000000000
--- a/pkgs/tools/misc/vimwiki-markdown/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  markdown,
-  pygments,
-}:
-
-buildPythonApplication rec {
-  version = "0.4.1";
-  format = "setuptools";
-  pname = "vimwiki-markdown";
-
-  src = fetchPypi {
-    inherit version pname;
-    hash = "sha256-hJl0OTE6kHucVGOxgOZBG0noYRfxma3yZSrUWEssLN4=";
-  };
-
-  propagatedBuildInputs = [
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
index 91adf946570c..d59b53f7e9af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3341,8 +3341,6 @@ with pkgs;
   vimpager = callPackage ../tools/misc/vimpager { };
   vimpager-latest = callPackage ../tools/misc/vimpager/latest.nix { };
 
-  vimwiki-markdown = python3Packages.callPackage ../tools/misc/vimwiki-markdown { };
-
   vkbasalt = callPackage ../tools/graphics/vkbasalt {
     vkbasalt32 = pkgsi686Linux.vkbasalt;
   };
