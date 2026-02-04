From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-extensions-cli: migrate to by-name, use pep517 & finalAttrs
Date: Wed, 04 Feb 2026 14:50:49 +0000
Message-ID: <486941.patch.1711fcc6770e@nixpkgs.nixlore.dev>
In-Reply-To: <486941@nixpkgs.nixlore.dev>
References: <486941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486941/commits/1711fcc6770ee0069948fd250b17b4c91a45c5aa
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-extensions-cli/package.nix       | 54 +++++++++++++++++
 .../misc/gnome-extensions-cli/default.nix     | 58 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-extensions-cli/package.nix
 delete mode 100644 pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix

diff --git a/pkgs/by-name/gn/gnome-extensions-cli/package.nix b/pkgs/by-name/gn/gnome-extensions-cli/package.nix
new file mode 100644
index 000000000000..374c556816b9
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-extensions-cli/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  gobject-introspection,
+  wrapGAppsNoGuiHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "gnome-extensions-cli";
+  version = "0.10.8";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "gnome_extensions_cli";
+    inherit (finalAttrs) version;
+    hash = "sha256-Tnf8BbW9u7d19ZtGTdMVHa6azbKekYRGOPEPNiB+y00=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsNoGuiHook
+  ];
+
+  pythonRelaxDeps = [
+    "more-itertools"
+    "packaging"
+  ];
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  dependencies = [
+    python3Packages.colorama
+    python3Packages.packaging
+    python3Packages.pydantic
+    python3Packages.requests
+    python3Packages.pygobject3
+    python3Packages.tqdm
+  ];
+
+  pythonImportsCheck = [
+    "gnome_extensions_cli"
+  ];
+
+  meta = {
+    homepage = "https://github.com/essembeh/gnome-extensions-cli";
+    description = "Command line tool to manage your GNOME Shell extensions";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dylanmtaylor ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
deleted file mode 100644
index c30d5281ed2f..000000000000
--- a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonApplication,
-  poetry-core,
-  colorama,
-  packaging,
-  pydantic,
-  requests,
-  pygobject3,
-  tqdm,
-  gobject-introspection,
-  wrapGAppsNoGuiHook,
-}:
-
-buildPythonApplication rec {
-  pname = "gnome-extensions-cli";
-  version = "0.10.8";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "gnome_extensions_cli";
-    inherit version;
-    hash = "sha256-Tnf8BbW9u7d19ZtGTdMVHa6azbKekYRGOPEPNiB+y00=";
-  };
-
-  nativeBuildInputs = [
-    gobject-introspection
-    poetry-core
-    wrapGAppsNoGuiHook
-  ];
-
-  pythonRelaxDeps = [
-    "more-itertools"
-    "packaging"
-  ];
-
-  propagatedBuildInputs = [
-    colorama
-    packaging
-    pydantic
-    requests
-    pygobject3
-    tqdm
-  ];
-
-  pythonImportsCheck = [
-    "gnome_extensions_cli"
-  ];
-
-  meta = {
-    homepage = "https://github.com/essembeh/gnome-extensions-cli";
-    description = "Command line tool to manage your GNOME Shell extensions";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dylanmtaylor ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04233628ff37..3dfcf1a1a2ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12067,8 +12067,6 @@ with pkgs;
     gnome49Extensions
     ;
 
-  gnome-extensions-cli = python3Packages.callPackage ../desktops/gnome/misc/gnome-extensions-cli { };
-
   gnome-session-ctl = callPackage ../by-name/gn/gnome-session/ctl.nix { };
 
   lomiri = recurseIntoAttrs (callPackage ../desktops/lomiri { });
