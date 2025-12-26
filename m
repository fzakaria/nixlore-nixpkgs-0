From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-compose: migrate to by-name, add tests
Date: Fri, 26 Dec 2025 15:52:23 +0000
Message-ID: <474371.patch.981558630fea@nixpkgs.nixlore.dev>
In-Reply-To: <474371@nixpkgs.nixlore.dev>
References: <474371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474371/commits/981558630feadda13caa27713872cc0603333a5c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../virtualization/podman-compose/default.nix | 42 ----------------
 pkgs/by-name/po/podman-compose/package.nix    | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/podman-compose/default.nix
 create mode 100644 pkgs/by-name/po/podman-compose/package.nix

diff --git a/pkgs/applications/virtualization/podman-compose/default.nix b/pkgs/applications/virtualization/podman-compose/default.nix
deleted file mode 100644
index 5288cb5f0855..000000000000
--- a/pkgs/applications/virtualization/podman-compose/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  python-dotenv,
-  pyyaml,
-  setuptools,
-  pypaBuildHook,
-}:
-
-buildPythonApplication rec {
-  version = "1.5.0";
-  pname = "podman-compose";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    repo = "podman-compose";
-    owner = "containers";
-    tag = "v${version}";
-    hash = "sha256-AEnq0wsDHaCxefaEX4lB+pCAIKzN0oyaBNm7t7tK/yI=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    python-dotenv
-    pyyaml
-  ];
-  propagatedBuildInputs = [ pypaBuildHook ];
-
-  meta = {
-    description = "Implementation of docker-compose with podman backend";
-    homepage = "https://github.com/containers/podman-compose";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.sikmir ];
-    teams = [ lib.teams.podman ];
-    mainProgram = "podman-compose";
-  };
-}
diff --git a/pkgs/by-name/po/podman-compose/package.nix b/pkgs/by-name/po/podman-compose/package.nix
new file mode 100644
index 000000000000..38dd0d3ef246
--- /dev/null
+++ b/pkgs/by-name/po/podman-compose/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  version = "1.5.0";
+  pname = "podman-compose";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    repo = "podman-compose";
+    owner = "containers";
+    tag = "v${version}";
+    hash = "sha256-AEnq0wsDHaCxefaEX4lB+pCAIKzN0oyaBNm7t7tK/yI=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    python-dotenv
+    pyyaml
+  ];
+
+  propagatedBuildInputs = [ python3Packages.pypaBuildHook ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    parameterized
+  ];
+
+  disabledTestPaths = [
+    "tests/integration" # requires running podman
+  ];
+
+  # versionCheckHook requires podman executable
+
+  meta = {
+    description = "Implementation of docker-compose with podman backend";
+    homepage = "https://github.com/containers/podman-compose";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.sikmir ];
+    teams = [ lib.teams.podman ];
+    mainProgram = "podman-compose";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02ee980f3aab..be5f6ca22856 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3608,8 +3608,6 @@ with pkgs;
 
   po4a = perlPackages.Po4a;
 
-  podman-compose = python3Packages.callPackage ../applications/virtualization/podman-compose { };
-
   polaris = callPackage ../servers/polaris { };
 
   polaris-web = callPackage ../servers/polaris/web.nix { };
