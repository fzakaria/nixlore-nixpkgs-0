From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pipcl: init at v4
Date: Tue, 28 Apr 2026 00:32:06 +0000
Message-ID: <514261.patch.c9b93814ba5b@nixpkgs.nixlore.dev>
In-Reply-To: <514261@nixpkgs.nixlore.dev>
References: <514261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514261/commits/c9b93814ba5bc705a0fb80757de08be68ec4cf69
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pipcl/default.nix          | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pipcl/default.nix

diff --git a/pkgs/development/python-modules/pipcl/default.nix b/pkgs/development/python-modules/pipcl/default.nix
new file mode 100644
index 000000000000..227a4eb5f5da
--- /dev/null
+++ b/pkgs/development/python-modules/pipcl/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pipcl";
+  version = "4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ArtifexSoftware";
+    repo = "pipcl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1dTjxMuOFWeK4L+m4dbllNVwV36MmhsICTplfEKIOxk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "pipcl"
+  ];
+
+  meta = {
+    description = "Python packaging operations for use by a `setup.py";
+    homepage = "https://github.com/ArtifexSoftware/pipcl";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe78be8ca2ac..9b0abf51d79e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12590,6 +12590,8 @@ self: super: with self; {
 
   pip-tools = callPackage ../development/python-modules/pip-tools { };
 
+  pipcl = callPackage ../development/python-modules/pipcl { };
+
   pipdate = callPackage ../development/python-modules/pipdate { };
 
   pipdeptree = callPackage ../development/python-modules/pipdeptree { };
