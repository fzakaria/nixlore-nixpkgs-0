From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/55] bashate: move to by-name, cleanup, fix
Date: Fri, 12 Sep 2025 07:46:04 +0000
Message-ID: <442290.patch.0f254718feb7@nixpkgs.nixlore.dev>
In-Reply-To: <442290@nixpkgs.nixlore.dev>
References: <442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442290/commits/0f254718feb7fc493e485bba2a6060628dc235c2
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashate/package.nix        | 48 +++++++++++++++++++++
 pkgs/development/tools/bashate/default.nix | 50 ----------------------
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 48 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/ba/bashate/package.nix
 delete mode 100644 pkgs/development/tools/bashate/default.nix

diff --git a/pkgs/by-name/ba/bashate/package.nix b/pkgs/by-name/ba/bashate/package.nix
new file mode 100644
index 000000000000..e405b8f66799
--- /dev/null
+++ b/pkgs/by-name/ba/bashate/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "bashate";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-S6tul3+DBacgU1+Pk/H7QsUh/LxKbCs9PXZx9C8iH0w=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    babel
+    pbr
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    fixtures
+    mock
+    stestr
+    testtools
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    stestr run
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "bashate" ];
+
+  meta = {
+    description = "Style enforcement for bash programs";
+    mainProgram = "bashate";
+    homepage = "https://opendev.org/openstack/bashate";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ fab ];
+    teams = [ lib.teams.openstack ];
+  };
+}
diff --git a/pkgs/development/tools/bashate/default.nix b/pkgs/development/tools/bashate/default.nix
deleted file mode 100644
index 975e34e30d63..000000000000
--- a/pkgs/development/tools/bashate/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  python3Packages,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "bashate";
-  version = "2.1.1";
-  pyproject = true;
-
-  disabled = python3Packages.pythonOlder "3.5";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-S6tul3+DBacgU1+Pk/H7QsUh/LxKbCs9PXZx9C8iH0w=";
-  };
-
-  build-system = with python3Packages; [ setuptools ];
-
-  dependencies = with python3Packages; [
-    babel
-    pbr
-    setuptools
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    fixtures
-    mock
-    stestr
-    testtools
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-    stestr run
-    runHook postCheck
-  '';
-
-  pythonImportsCheck = [ "bashate" ];
-
-  meta = with lib; {
-    description = "Style enforcement for bash programs";
-    mainProgram = "bashate";
-    homepage = "https://opendev.org/openstack/bashate";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
-    teams = [ teams.openstack ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a90342f12eeb..aaf1618c731d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1612,10 +1612,6 @@ with pkgs;
     httpServer = true;
   };
 
-  bashate = python3Packages.callPackage ../development/tools/bashate {
-    python3Packages = python311Packages;
-  };
-
   inherit (callPackages ../tools/security/bitwarden-directory-connector { })
     bitwarden-directory-connector-cli
     bitwarden-directory-connector
