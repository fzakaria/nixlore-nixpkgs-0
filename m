From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioindiallsky: init at 0.1.6
Date: Sun, 11 Oct 2026 22:56:38 +0000
Message-ID: <573000.patch.59b14d853187@nixpkgs.nixlore.dev>
In-Reply-To: <573000@nixpkgs.nixlore.dev>
References: <573000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573000/commits/59b14d85318733a7bd2a5bc13da452ef6cd21de0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioindiallsky/default.nix  | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioindiallsky/default.nix

diff --git a/pkgs/development/python-modules/aioindiallsky/default.nix b/pkgs/development/python-modules/aioindiallsky/default.nix
new file mode 100644
index 000000000000..c3b5e1488a00
--- /dev/null
+++ b/pkgs/development/python-modules/aioindiallsky/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  aioresponses,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aioindiallsky";
+  version = "0.1.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "TN-1";
+    repo = "aioindiallsky";
+    tag = "V${finalAttrs.version}";
+    hash = "sha256-A7TRlQNeUC+bwXeAe8AaayV33rEBSil38oOQOyMKtW8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aioindiallsky" ];
+
+  meta = {
+    description = "Asynchronous Python client library for indi-allsky API & WebSocket event stream";
+    homepage = "https://github.com/TN-1/aioindiallsky";
+    changelog = "https://github.com/TN-1/aioindiallsky/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c95685d0173..854444f20739 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -394,6 +394,8 @@ self: super: with self; {
 
   aioimmich = callPackage ../development/python-modules/aioimmich { };
 
+  aioindiallsky = callPackage ../development/python-modules/aioindiallsky { };
+
   aiointercept = callPackage ../development/python-modules/aiointercept { };
 
   aioipp = callPackage ../development/python-modules/aioipp { };
