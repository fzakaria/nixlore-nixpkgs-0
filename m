From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.python-avatars: init at 1.4.1
Date: Tue, 28 Oct 2025 12:43:19 +0000
Message-ID: <456442.patch.eb713d9c3d8a@nixpkgs.nixlore.dev>
In-Reply-To: <456442@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442/commits/eb713d9c3d8a35c76d52f0c00f3f02fbad342885
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-avatars/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-avatars/default.nix

diff --git a/pkgs/development/python-modules/python-avatars/default.nix b/pkgs/development/python-modules/python-avatars/default.nix
new file mode 100644
index 000000000000..7ba731110076
--- /dev/null
+++ b/pkgs/development/python-modules/python-avatars/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "python-avatars";
+  version = "1.4.1";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ibonn";
+    repo = "python_avatars";
+    tag = "v${version}";
+    hash = "sha256-8/uhzOr0AukH0VgUhnsPNSEGJ2D5z1tqdIKzNHyHCgY=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "python_avatars" ];
+
+  meta = {
+    description = "Avatar generation package for Python";
+    homepage = "https://github.com/ibonn/python_avatars";
+    changelog = "https://github.com/ibonn/python_avatars/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 814de4876a21..0526ae598416 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15395,6 +15395,8 @@ self: super: with self; {
 
   python-arango = callPackage ../development/python-modules/python-arango { };
 
+  python-avatars = callPackage ../development/python-modules/python-avatars { };
+
   python-awair = callPackage ../development/python-modules/python-awair { };
 
   python-axolotl = callPackage ../development/python-modules/python-axolotl { };
