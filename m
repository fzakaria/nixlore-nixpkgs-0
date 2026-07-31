From: "tincotema" <tincotema@tincotema.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.zapf: init at 0.6.1
Date: Fri, 31 Jul 2026 06:34:46 +0000
Message-ID: <547650.patch.39a0b390c051@nixpkgs.nixlore.dev>
In-Reply-To: <547650@nixpkgs.nixlore.dev>
References: <547650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650/commits/39a0b390c0515c11cbc7267c9c8427077974d7da
X-GitHub-Login: tincotema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zapf/default.nix           | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/zapf/default.nix

diff --git a/pkgs/development/python-modules/zapf/default.nix b/pkgs/development/python-modules/zapf/default.nix
new file mode 100644
index 000000000000..a275e6bb5bef
--- /dev/null
+++ b/pkgs/development/python-modules/zapf/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchgit,
+  setuptools,
+  setuptools-scm,
+  numpy,
+  pytango,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "zapf";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchgit {
+    url = "https://forge.frm2.tum.de/review/mlz/pils/zapf";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-dY3pmYbLzReXrMLjN5aZ2BVoKi1EtFGB/Gs1GoP4IDE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  # setuptools-scm normally derives the version from git tags/history, but
+  # fetchgit gives a shallow, tag-less checkout by default. Pin the version
+  # explicitly instead of also needing `leaveDotGit`/deepClone = true.
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  dependencies = [
+    numpy
+  ];
+
+  passthru.optional-dependencies = {
+    tango = [ pytango ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "zapf" ];
+
+  meta = {
+    description = "Client library for the PILS PLC interface specification";
+    homepage = "https://forge.frm2.tum.de/review/plugins/gitiles/mlz/pils/zapf";
+    changelog = "https://forge.frm2.tum.de/review/plugins/gitiles/mlz/pils/zapf/+/refs/tags/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ tincotema ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2d4dc782a7d..120d7476f589 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22540,6 +22540,8 @@ self: super: with self; {
 
   zammad-py = callPackage ../development/python-modules/zammad-py { };
 
+  zapf = callPackage ../development/python-modules/zapf { };
+
   zarr = callPackage ../development/python-modules/zarr { };
 
   zc-buildout = callPackage ../development/python-modules/zc-buildout { };
