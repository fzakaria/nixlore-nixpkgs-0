From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] python3Packages.dinghy: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:47 +0000
Message-ID: <482889.patch.c3d9664b96d3@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/c3d9664b96d35d66673ad59605bc1518844066b4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dinghy/package.nix            |  5 ++
 pkgs/by-name/di/dinghy/unwrapped.nix          | 63 +++++++++++++++++++
 .../python-modules/dinghy/default.nix         | 63 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 69 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/di/dinghy/package.nix
 create mode 100644 pkgs/by-name/di/dinghy/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/dinghy/default.nix

diff --git a/pkgs/by-name/di/dinghy/package.nix b/pkgs/by-name/di/dinghy/package.nix
new file mode 100644
index 000000000000..9ed1fe593413
--- /dev/null
+++ b/pkgs/by-name/di/dinghy/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.dinghy
diff --git a/pkgs/by-name/di/dinghy/unwrapped.nix b/pkgs/by-name/di/dinghy/unwrapped.nix
new file mode 100644
index 000000000000..0e9b159ec976
--- /dev/null
+++ b/pkgs/by-name/di/dinghy/unwrapped.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  aiofiles,
+  aiohttp,
+  backports-datetime-fromisoformat,
+  click,
+  click-log,
+  emoji,
+  glom,
+  jinja2,
+  pyyaml,
+  freezegun,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "dinghy";
+  version = "1.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nedbat";
+    repo = "dinghy";
+    tag = version;
+    hash = "sha256-51BXQdDxlI6+3ctDSa/6tyRXBb1E9BVej9qy7WtkOGM=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [
+    aiofiles
+    aiohttp
+    backports-datetime-fromisoformat
+    click
+    click-log
+    emoji
+    glom
+    jinja2
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    freezegun
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "dinghy.cli" ];
+
+  meta = {
+    description = "GitHub activity digest tool";
+    mainProgram = "dinghy";
+    homepage = "https://github.com/nedbat/dinghy";
+    changelog = "https://github.com/nedbat/dinghy/blob/${src.tag}/CHANGELOG.rst";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      trundle
+      veehaitch
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/dinghy/default.nix b/pkgs/development/python-modules/dinghy/default.nix
deleted file mode 100644
index 0e9b159ec976..000000000000
--- a/pkgs/development/python-modules/dinghy/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  aiofiles,
-  aiohttp,
-  backports-datetime-fromisoformat,
-  click,
-  click-log,
-  emoji,
-  glom,
-  jinja2,
-  pyyaml,
-  freezegun,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "dinghy";
-  version = "1.4.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "nedbat";
-    repo = "dinghy";
-    tag = version;
-    hash = "sha256-51BXQdDxlI6+3ctDSa/6tyRXBb1E9BVej9qy7WtkOGM=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
-    aiofiles
-    aiohttp
-    backports-datetime-fromisoformat
-    click
-    click-log
-    emoji
-    glom
-    jinja2
-    pyyaml
-  ];
-
-  nativeCheckInputs = [
-    freezegun
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "dinghy.cli" ];
-
-  meta = {
-    description = "GitHub activity digest tool";
-    mainProgram = "dinghy";
-    homepage = "https://github.com/nedbat/dinghy";
-    changelog = "https://github.com/nedbat/dinghy/blob/${src.tag}/CHANGELOG.rst";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      trundle
-      veehaitch
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b74314a6dce3..9157d05dde0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -326,8 +326,6 @@ with pkgs;
 
   dhallToNix = callPackage ../build-support/dhall/to-nix.nix { };
 
-  dinghy = with python3Packages; toPythonApplication dinghy;
-
   djgpp = djgpp_i586;
   djgpp_i586 = callPackage ../development/compilers/djgpp {
     targetArchitecture = "i586";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cbd698ce17e5..97927bc20209 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3930,7 +3930,7 @@ self: super: with self; {
 
   dill = callPackage ../development/python-modules/dill { };
 
-  dinghy = callPackage ../development/python-modules/dinghy { };
+  dinghy = callPackage ../by-name/di/dinghy/unwrapped.nix { };
 
   dingz = callPackage ../development/python-modules/dingz { };
 
