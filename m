From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.pixelmatch: init at 0.3.0
Date: Tue, 09 Sep 2025 08:05:25 +0000
Message-ID: <441404.patch.3526653f06f6@nixpkgs.nixlore.dev>
In-Reply-To: <441404@nixpkgs.nixlore.dev>
References: <441404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441404/commits/3526653f06f6e2c83e1f60684f618c3650c3e444
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pixel-level image comparison library

https://github.com/whtsky/pixelmatch-py
---
 .../python-modules/pixelmatch/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pixelmatch/default.nix

diff --git a/pkgs/development/python-modules/pixelmatch/default.nix b/pkgs/development/python-modules/pixelmatch/default.nix
new file mode 100644
index 000000000000..caf05dac0eb2
--- /dev/null
+++ b/pkgs/development/python-modules/pixelmatch/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pillow,
+  poetry-core,
+  pytest-benchmark,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pixelmatch";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "whtsky";
+    repo = "pixelmatch-py";
+    tag = "v${version}";
+    hash = "sha256-aggZKq+364Nj34oD9GNgyHREiKNJFixbgo3nAmE6hTQ=";
+  };
+
+  build-system = [ poetry-core ];
+
+  nativeCheckInputs = [
+    pillow
+    pytest-benchmark
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pixelmatch" ];
+
+  pytestFlagsArray = [ "--benchmark-disable" ];
+
+  # Issue with loading the fixtures
+  doCheck = false;
+
+  meta = {
+    description = "Pixel-level image comparison library";
+    homepage = "https://github.com/whtsky/pixelmatch-py";
+    changelog = "https://github.com/whtsky/pixelmatch-py/releases/tag/${src.tag}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eefb6e452e83..efdcb929e2df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11829,6 +11829,8 @@ self: super: with self; {
 
   pixel-ring = callPackage ../development/python-modules/pixel-ring { };
 
+  pixelmatch = callPackage ../development/python-modules/pixelmatch { };
+
   pizzapi = callPackage ../development/python-modules/pizzapi { };
 
   pjsua2 =
