From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legendary-gl: move to by-name, modernize
Date: Sat, 11 Oct 2025 14:04:14 +0000
Message-ID: <451006.patch.ac0da8e80f9e@nixpkgs.nixlore.dev>
In-Reply-To: <451006@nixpkgs.nixlore.dev>
References: <451006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451006/commits/ac0da8e80f9e724677f3ab2d3eb071b03f766629
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legendary-gl/package.nix | 45 ++++++++++++++++++++++++
 pkgs/games/legendary-gl/default.nix      | 44 -----------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 45 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/le/legendary-gl/package.nix
 delete mode 100644 pkgs/games/legendary-gl/default.nix

diff --git a/pkgs/by-name/le/legendary-gl/package.nix b/pkgs/by-name/le/legendary-gl/package.nix
new file mode 100644
index 000000000000..cf0c0dc8bb79
--- /dev/null
+++ b/pkgs/by-name/le/legendary-gl/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  gitUpdater,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "legendary-gl"; # Name in pypi
+  version = "0.20.34";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "derrod";
+    repo = "legendary";
+    rev = "56d439ed2d3d9f34e2b08fa23e627c23a487b8d6";
+    hash = "sha256-yCHeeEGw+9gtRMGyIhbStxJhmSM/1Fqly7HSRDkZILQ=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+    filelock
+  ];
+
+  disabled = python3Packages.pythonOlder "3.8";
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "legendary" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Free and open-source Epic Games Launcher alternative";
+    homepage = "https://github.com/derrod/legendary";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ equirosa ];
+    mainProgram = "legendary";
+  };
+}
diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
deleted file mode 100644
index 30b58df3f040..000000000000
--- a/pkgs/games/legendary-gl/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  gitUpdater,
-  fetchFromGitHub,
-  buildPythonApplication,
-  pythonOlder,
-  requests,
-  filelock,
-}:
-
-buildPythonApplication {
-  pname = "legendary-gl"; # Name in pypi
-  version = "0.20.34";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "derrod";
-    repo = "legendary";
-    rev = "56d439ed2d3d9f34e2b08fa23e627c23a487b8d6";
-    sha256 = "sha256-yCHeeEGw+9gtRMGyIhbStxJhmSM/1Fqly7HSRDkZILQ=";
-  };
-
-  propagatedBuildInputs = [
-    requests
-    filelock
-  ];
-
-  disabled = pythonOlder "3.8";
-
-  # no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "legendary" ];
-
-  meta = with lib; {
-    description = "Free and open-source Epic Games Launcher alternative";
-    homepage = "https://github.com/derrod/legendary";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ equirosa ];
-    mainProgram = "legendary";
-  };
-
-  passthru.updateScript = gitUpdater { };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7929573bb49d..77eb4aee9fb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13485,8 +13485,6 @@ with pkgs;
 
   leela-zero = libsForQt5.callPackage ../games/leela-zero { };
 
-  legendary-gl = python3Packages.callPackage ../games/legendary-gl { };
-
   liquidwar = callPackage ../games/liquidwar {
     guile = guile_2_0;
   };
