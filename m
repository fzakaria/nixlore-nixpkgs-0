From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thinkpad-scripts: migrate to by-name, modernize
Date: Fri, 26 Dec 2025 14:58:40 +0000
Message-ID: <474355.patch.3c35d9c56608@nixpkgs.nixlore.dev>
In-Reply-To: <474355@nixpkgs.nixlore.dev>
References: <474355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474355/commits/3c35d9c5660883b188fa723b4edf9f38a0fc7390
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/th/thinkpad-scripts/package.nix | 33 ++++++++++++++++++++
 pkgs/tools/misc/thinkpad-scripts/default.nix | 28 -----------------
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 33 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/th/thinkpad-scripts/package.nix
 delete mode 100644 pkgs/tools/misc/thinkpad-scripts/default.nix

diff --git a/pkgs/by-name/th/thinkpad-scripts/package.nix b/pkgs/by-name/th/thinkpad-scripts/package.nix
new file mode 100644
index 000000000000..1d37b8f016dc
--- /dev/null
+++ b/pkgs/by-name/th/thinkpad-scripts/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "thinkpad-scripts";
+  version = "4.12.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "martin-ueding";
+    repo = "thinkpad-scripts";
+    tag = "v${version}";
+    hash = "sha256-foraZWLYV/Rg+TcKy3atAwhXqCBeQeXs+orzWzLqTSE=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    setuptools
+  ];
+
+  meta = {
+    description = "Screen rotation, docking and other scripts for ThinkPad® X220 and X230 Tablet";
+    homepage = "https://github.com/martin-ueding/thinkpad-scripts";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ dawidsowa ];
+  };
+}
diff --git a/pkgs/tools/misc/thinkpad-scripts/default.nix b/pkgs/tools/misc/thinkpad-scripts/default.nix
deleted file mode 100644
index 605e35f9c5af..000000000000
--- a/pkgs/tools/misc/thinkpad-scripts/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "thinkpad-scripts";
-  version = "4.12.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "martin-ueding";
-    repo = "thinkpad-scripts";
-    rev = "v${version}";
-    sha256 = "08adx8r5pwwazbnfahay42l5f203mmvcn2ipz5hg8myqc9jxm2ky";
-  };
-
-  propagatedBuildInputs = [ setuptools ];
-
-  meta = {
-    description = "Screen rotation, docking and other scripts for ThinkPad® X220 and X230 Tablet";
-    homepage = "https://github.com/martin-ueding/thinkpad-scripts";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ dawidsowa ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02ee980f3aab..04eaa6a172da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3863,8 +3863,6 @@ with pkgs;
 
   texworks = qt6Packages.callPackage ../applications/editors/texworks { };
 
-  thinkpad-scripts = python3.pkgs.callPackage ../tools/misc/thinkpad-scripts { };
-
   tiled = libsForQt5.callPackage ../applications/editors/tiled { };
 
   tinc = callPackage ../tools/networking/tinc { };
