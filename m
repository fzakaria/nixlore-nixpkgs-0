From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] infisicalsdk: move to python-packages
Date: Thu, 20 Aug 2026 16:34:03 +0000
Message-ID: <554734.patch.518f909e2de6@nixpkgs.nixlore.dev>
In-Reply-To: <554734@nixpkgs.nixlore.dev>
References: <554734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554734/commits/518f909e2de6313f1d3b27bac3cf645dd0825abc
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is clearly a library... should not be a top-level package!

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/in/infisicalsdk/package.nix      | 49 ----------------
 .../python-modules/infisicalsdk/default.nix   | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 58 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/in/infisicalsdk/package.nix
 create mode 100644 pkgs/development/python-modules/infisicalsdk/default.nix

diff --git a/pkgs/by-name/in/infisicalsdk/package.nix b/pkgs/by-name/in/infisicalsdk/package.nix
deleted file mode 100644
index 09b44e3e4fca..000000000000
--- a/pkgs/by-name/in/infisicalsdk/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonPackage (finalAttrs: {
-  pname = "infisicalsdk";
-  version = "1.0.16";
-  pyproject = true;
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "Infisical";
-    repo = "python-sdk-official";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2bfT99ynl14CSbqIOG2SMQb3oW+uAWD+iJifdMQG8CE=";
-  };
-
-  # fix version in setup.py AND pyproject.toml
-  postPatch = ''
-    substituteInPlace ./setup.py --replace-fail \
-      'VERSION = "1.0.1"' 'VERSION = "${finalAttrs.version}"'
-  '';
-  nativeBuildInputs = [ python3Packages.pyprojectVersionPatchHook ];
-
-  build-system = [ python3Packages.setuptools ];
-
-  dependencies = with python3Packages; [
-    python-dateutil
-    aenum
-    requests
-    boto3
-    botocore
-  ];
-
-  pythonImportsCheck = [ "infisical_sdk" ];
-
-  doCheck = false; # tests require network access + api keys
-
-  meta = {
-    homepage = "https://github.com/Infisical/python-sdk-official";
-    description = "Infisical Python SDK";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ artur-sannikov ];
-    teams = [ lib.teams.infisical ];
-  };
-})
diff --git a/pkgs/development/python-modules/infisicalsdk/default.nix b/pkgs/development/python-modules/infisicalsdk/default.nix
new file mode 100644
index 000000000000..cee628c1fd61
--- /dev/null
+++ b/pkgs/development/python-modules/infisicalsdk/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyprojectVersionPatchHook,
+  setuptools,
+  python-dateutil,
+  aenum,
+  requests,
+  boto3,
+  botocore,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "infisicalsdk";
+  version = "1.0.16";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Infisical";
+    repo = "python-sdk-official";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2bfT99ynl14CSbqIOG2SMQb3oW+uAWD+iJifdMQG8CE=";
+  };
+
+  # fix version in setup.py AND pyproject.toml
+  postPatch = ''
+    substituteInPlace ./setup.py --replace-fail \
+      'VERSION = "1.0.1"' 'VERSION = "${finalAttrs.version}"'
+  '';
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    python-dateutil
+    aenum
+    requests
+    boto3
+    botocore
+  ];
+
+  pythonImportsCheck = [ "infisical_sdk" ];
+
+  doCheck = false; # tests require network access + api keys
+
+  meta = {
+    homepage = "https://github.com/Infisical/python-sdk-official";
+    description = "Infisical Python SDK";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ artur-sannikov ];
+    teams = [ lib.teams.infisical ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0492a6bbc13a..04bb412aea2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8292,6 +8292,8 @@ self: super: with self; {
 
   infinity = callPackage ../development/python-modules/infinity { };
 
+  infisicalsdk = callPackage ../development/python-modules/infisicalsdk { };
+
   inflate64 = callPackage ../development/python-modules/inflate64 { };
 
   inflect = callPackage ../development/python-modules/inflect { };
