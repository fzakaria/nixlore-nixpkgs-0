From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python3Packages.pytest-mysql: init at 5.0.1
Date: Sat, 31 Oct 2026 18:52:25 +0000
Message-ID: <581494.patch.66e679d69da1@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/66e679d69da1ec3fdf5026a21ff5518dfd9ca3f6
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-mysql/default.nix   | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-mysql/default.nix

diff --git a/pkgs/development/python-modules/pytest-mysql/default.nix b/pkgs/development/python-modules/pytest-mysql/default.nix
new file mode 100644
index 000000000000..6c930ca96754
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-mysql/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  mirakuru,
+  port-for,
+  pymysql,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytest-mysql";
+  version = "5.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dbfixtures";
+    repo = "pytest-mysql";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XmRu8lz2pIhOEsNT0DhD1Vypne1DkFL02KiVEsYb6Vk=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv-build>=0.12,<0.13" "uv_build"
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    mirakuru
+    port-for
+    pymysql
+  ];
+
+  # There seems to be no mysqlTestHook yet
+  doCheck = false;
+  pythonRemoveDeps = [ "pytest" ];
+
+  pythonImportsCheck = [
+    "pytest_mysql"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "This is a pytest plugin, that enables you to test your code that relies on a running MySQL Database. It allows you to specify fixtures for MySQL process and client";
+    homepage = "https://github.com/dbfixtures/pytest-mysql";
+    changelog = "https://github.com/dbfixtures/pytest-mysql/blob/${finalAttrs.src.rev}/CHANGES.rst";
+    license = with lib.licenses; [
+      # Project also contains a GPL3 file, but doesn't mention it in any source files
+      lgpl3Plus
+    ];
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f69184608020..189fac907854 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16819,6 +16819,8 @@ self: super: with self; {
 
   pytest-mypy-plugins = callPackage ../development/python-modules/pytest-mypy-plugins { };
 
+  pytest-mysql = callPackage ../development/python-modules/pytest-mysql { };
+
   pytest-notebook = callPackage ../development/python-modules/pytest-notebook { };
 
   pytest-order = callPackage ../development/python-modules/pytest-order { };
