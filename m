From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pixelmatch: init at 0.3.0
Date: Tue, 02 Sep 2025 12:32:52 +0000
Message-ID: <439528.patch.2aa4bd6d50a6@nixpkgs.nixlore.dev>
In-Reply-To: <439528@nixpkgs.nixlore.dev>
References: <439528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439528/commits/2aa4bd6d50a6293e972883ddbdd9e546a17440d2
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pixelmatch/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pixelmatch/default.nix

diff --git a/pkgs/development/python-modules/pixelmatch/default.nix b/pkgs/development/python-modules/pixelmatch/default.nix
new file mode 100644
index 000000000000..03bf5db92d6d
--- /dev/null
+++ b/pkgs/development/python-modules/pixelmatch/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchgit,
+  pillow,
+  poetry-core,
+  pytestCheckHook,
+  pytest-benchmark,
+  pythonOlder,
+}:
+let
+  owner = "whtsky";
+  repo = "pixelmatch-py";
+in
+buildPythonPackage rec {
+  pname = "pixelmatch";
+  version = "0.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchgit {
+    url = "https://github.com/whtsky/pixelmatch-py.git";
+    tag = "v${version}";
+    hash = "sha256-xq0LT7v83YRz0baw24iDXiuUxiNPMEsiZNIewsH3JPw=";
+    fetchLFS = true;
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  nativeCheckInputs = [
+    pillow
+    pytest-benchmark
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pixelmatch" ];
+
+  meta = {
+    description = "A pixel-level image comparison library";
+    homepage = "https://github.com/whtsky/pixelmatch-py";
+    changelog = "https://github.com/whtsky/pixelmatch-py/tree/v${version}#changelog";
+    license = with lib.licenses; [ isc ];
+    teams = [ lib.teams.geospatial ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f0135c1ca6d..df4308216d36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11853,6 +11853,8 @@ self: super: with self; {
 
   pixel-ring = callPackage ../development/python-modules/pixel-ring { };
 
+  pixelmatch = callPackage ../development/python-modules/pixelmatch { };
+
   pizzapi = callPackage ../development/python-modules/pizzapi { };
 
   pjsua2 =
