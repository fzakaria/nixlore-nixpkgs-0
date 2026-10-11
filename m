From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.my-pv: init at 0.0.13
Date: Sun, 11 Oct 2026 23:45:37 +0000
Message-ID: <573014.patch.c5c78b35b517@nixpkgs.nixlore.dev>
In-Reply-To: <573014@nixpkgs.nixlore.dev>
References: <573014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573014/commits/c5c78b35b5172e4fda5ef7e6696bd0b17a2b22b8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/my-pv/default.nix          | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/my-pv/default.nix

diff --git a/pkgs/development/python-modules/my-pv/default.nix b/pkgs/development/python-modules/my-pv/default.nix
new file mode 100644
index 000000000000..844e81516809
--- /dev/null
+++ b/pkgs/development/python-modules/my-pv/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "my-pv";
+  version = "0.0.13";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "my-PV";
+    repo = "py-mypv";
+    tag = finalAttrs.version;
+    hash = "sha256-qzVm5L9C5dlaZA45kbrEGxWGDqFmM5HljU3b+YDk7C0=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "my_pv" ];
+
+  meta = {
+    description = "Library to interface with my-PV devices";
+    homepage = "https://github.com/my-PV/py-mypv";
+    changelog = "https://github.com/my-PV/py-mypv/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..cccdcce2d473 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11468,6 +11468,8 @@ self: super: with self; {
 
   mxnet = callPackage ../development/python-modules/mxnet { };
 
+  my-pv = callPackage ../development/python-modules/my-pv { };
+
   myfitnesspal = callPackage ../development/python-modules/myfitnesspal { };
 
   mygene = callPackage ../development/python-modules/mygene { };
