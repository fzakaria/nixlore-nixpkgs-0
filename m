From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] tidal-dl: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:24 +0000
Message-ID: <483842.patch.c9fc9e9c249c@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/c9fc9e9c249c34a628b33005a9eff0aeb3cc3234
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ti/tidal-dl/package.nix  | 27 ++++++++++++++++++++++++++
 pkgs/tools/audio/tidal-dl/default.nix | 28 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 27 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/ti/tidal-dl/package.nix
 delete mode 100644 pkgs/tools/audio/tidal-dl/default.nix

diff --git a/pkgs/by-name/ti/tidal-dl/package.nix b/pkgs/by-name/ti/tidal-dl/package.nix
new file mode 100644
index 000000000000..e89e05d6dbae
--- /dev/null
+++ b/pkgs/by-name/ti/tidal-dl/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "tidal-dl";
+  version = "2022.10.31.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-b2AAsiI3n2/v6HC37fMI/d8UcxZxsWM+fnWvdajHrOg=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ aigpy ];
+
+  meta = {
+    homepage = "https://github.com/yaronzz/Tidal-Media-Downloader";
+    description = "Application that lets you download videos and tracks from Tidal";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.misterio77 ];
+    platforms = lib.platforms.all;
+    mainProgram = "tidal-dl";
+  };
+}
diff --git a/pkgs/tools/audio/tidal-dl/default.nix b/pkgs/tools/audio/tidal-dl/default.nix
deleted file mode 100644
index 89fb185d793e..000000000000
--- a/pkgs/tools/audio/tidal-dl/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  aigpy,
-}:
-
-buildPythonApplication rec {
-  pname = "tidal-dl";
-  version = "2022.10.31.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-b2AAsiI3n2/v6HC37fMI/d8UcxZxsWM+fnWvdajHrOg=";
-  };
-
-  propagatedBuildInputs = [ aigpy ];
-
-  meta = {
-    homepage = "https://github.com/yaronzz/Tidal-Media-Downloader";
-    description = "Application that lets you download videos and tracks from Tidal";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.misterio77 ];
-    platforms = lib.platforms.all;
-    mainProgram = "tidal-dl";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3787e8e17938..2ac4157d6440 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13242,8 +13242,6 @@ with pkgs;
 
   swift-corelibs-libdispatch = swiftPackages.Dispatch;
 
-  tidal-dl = python3Packages.callPackage ../tools/audio/tidal-dl { };
-
   duden = python3Packages.toPythonApplication python3Packages.duden;
 
   yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
