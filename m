From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.minisbd: init at 0.9.3
Date: Tue, 17 Feb 2026 21:23:14 +0000
Message-ID: <491510.patch.2572f96df44b@nixpkgs.nixlore.dev>
In-Reply-To: <491510@nixpkgs.nixlore.dev>
References: <491510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491510/commits/2572f96df44b382e7ebe5396ee4d17150611fa21
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds minisbd, a dependency of argostranslate 1.11.0. See
https://github.com/NixOS/nixpkgs/pull/491472.
---
 .../python-modules/minisbd/default.nix        | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/minisbd/default.nix

diff --git a/pkgs/development/python-modules/minisbd/default.nix b/pkgs/development/python-modules/minisbd/default.nix
new file mode 100644
index 000000000000..51e49500160e
--- /dev/null
+++ b/pkgs/development/python-modules/minisbd/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build-system
+  hatchling,
+  # dependencies
+  filelock,
+  numpy,
+  onnxruntime,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "minisbd";
+  version = "0.9.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LibreTranslate";
+    repo = "MiniSBD";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QAIuggOxoFeod4CaTDXDQj6UGwRpy4N1Pw0pTXHs7/A=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    filelock
+    numpy
+    onnxruntime
+  ];
+
+  pythonImportsCheck = [
+    "minisbd"
+  ];
+
+  meta = {
+    description = "Free and open source library for fast sentence boundary detection";
+    homepage = finalAttrs.src.meta.homepage;
+    changelog = "https://github.com/LibreTranslate/MiniSBD/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ Stebalien ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d294524ca5e..07e4a3d02a04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9760,6 +9760,8 @@ self: super: with self; {
 
   minio = callPackage ../development/python-modules/minio { };
 
+  minisbd = callPackage ../development/python-modules/minisbd { };
+
   miniupnpc = callPackage ../development/python-modules/miniupnpc { };
 
   mip = callPackage ../development/python-modules/mip { };
