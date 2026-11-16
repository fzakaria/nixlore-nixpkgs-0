From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.zipremove: init at 0.10.0
Date: Mon, 16 Nov 2026 22:27:28 +0000
Message-ID: <589208.patch.f0733b633b84@nixpkgs.nixlore.dev>
In-Reply-To: <589208@nixpkgs.nixlore.dev>
References: <589208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589208/commits/f0733b633b846eecf758e309541e6706f1b5739c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zipremove/default.nix      | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/zipremove/default.nix

diff --git a/pkgs/development/python-modules/zipremove/default.nix b/pkgs/development/python-modules/zipremove/default.nix
new file mode 100644
index 000000000000..81ddf6e2ae1f
--- /dev/null
+++ b/pkgs/development/python-modules/zipremove/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "zipremove";
+  version = "0.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "danny0838";
+    repo = "zipremove";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tcnE+RoU64aCoJHc1GoY7q3SDr8CTfYHbsNjej+A5d4=";
+  };
+
+  build-system = [ setuptools ];
+
+  # The tests import helpers from CPython's test suite that are not packaged.
+  doCheck = false;
+
+  pythonImportsCheck = [ "zipremove" ];
+
+  meta = {
+    changelog = "https://github.com/danny0838/zipremove/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    description = "Extended `zipfile.ZipFile` with remove-related capabilities";
+    homepage = "https://github.com/danny0838/zipremove";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.mdaniels5757 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 43ae58a8945a..1c54a305b81d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23434,6 +23434,8 @@ self: super: with self; {
 
   zipp = callPackage ../development/python-modules/zipp { };
 
+  zipremove = callPackage ../development/python-modules/zipremove { };
+
   zipstream-ng = callPackage ../development/python-modules/zipstream-ng { };
 
   zlib-ng = callPackage ../development/python-modules/zlib-ng { inherit (pkgs) zlib-ng; };
