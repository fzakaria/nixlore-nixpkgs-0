From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djhtml: Migrate to by-name
Date: Mon, 14 Jul 2025 19:26:56 +0000
Message-ID: <425186.patch.2eedfc337dc8@nixpkgs.nixlore.dev>
In-Reply-To: <425186@nixpkgs.nixlore.dev>
References: <425186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425186/commits/2eedfc337dc80ca3a296a2c076c9ccab34f64d9f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djhtml/package.nix        | 30 ++++++++++++++++++++++
 pkgs/development/tools/djhtml/default.nix | 31 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 30 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/dj/djhtml/package.nix
 delete mode 100644 pkgs/development/tools/djhtml/default.nix

diff --git a/pkgs/by-name/dj/djhtml/package.nix b/pkgs/by-name/dj/djhtml/package.nix
new file mode 100644
index 000000000000..2f4f4be65d3d
--- /dev/null
+++ b/pkgs/by-name/dj/djhtml/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "djhtml";
+  version = "3.0.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rtts";
+    repo = "djhtml";
+    tag = version;
+    hash = "sha256-1bopV6mjwjXdoIN9i3An4NvSpeGcVlQ24nLLjP/UfQU=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  pythonImportsCheck = [ "djhtml" ];
+
+  meta = {
+    homepage = "https://github.com/rtts/djhtml";
+    description = "Django/Jinja template indenter";
+    changelog = "https://github.com/rtts/djhtml/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "djhtml";
+  };
+}
diff --git a/pkgs/development/tools/djhtml/default.nix b/pkgs/development/tools/djhtml/default.nix
deleted file mode 100644
index dc94350fdb2b..000000000000
--- a/pkgs/development/tools/djhtml/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  setuptools,
-}:
-buildPythonApplication rec {
-  pname = "djhtml";
-  version = "3.0.8";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "rtts";
-    repo = "djhtml";
-    tag = version;
-    hash = "sha256-1bopV6mjwjXdoIN9i3An4NvSpeGcVlQ24nLLjP/UfQU=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonImportsCheck = [ "djhtml" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/rtts/djhtml";
-    description = "Django/Jinja template indenter";
-    changelog = "https://github.com/rtts/djhtml/releases/tag/${src.tag}";
-    license = licenses.gpl3Plus;
-    maintainers = [ ];
-    mainProgram = "djhtml";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d9af12de2a7..72f0db0da184 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -395,8 +395,6 @@ with pkgs;
     }
   );
 
-  djhtml = python3Packages.callPackage ../development/tools/djhtml { };
-
   dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
 
   dnf4 = python3Packages.callPackage ../development/python-modules/dnf4/wrapper.nix { };
