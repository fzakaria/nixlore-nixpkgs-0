From: "Lucas Bergman" <lucas@bergmans.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] miltertest: init at 1.0.0
Date: Mon, 12 Jan 2026 16:01:21 +0000
Message-ID: <479404.patch.81e5327feea3@nixpkgs.nixlore.dev>
In-Reply-To: <479404@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404/commits/81e5327feea3939e088f967cdf41fb8f34cf82db
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pure Python implementation of the milter protocol based originally
on siebenmann/python-milter-tools. It is primarily (only?) used for the test
suite for flowerysong/OpenARC.
---
 .../python-modules/miltertest/default.nix     | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/miltertest/default.nix

diff --git a/pkgs/development/python-modules/miltertest/default.nix b/pkgs/development/python-modules/miltertest/default.nix
new file mode 100644
index 000000000000..029f3eca1f6f
--- /dev/null
+++ b/pkgs/development/python-modules/miltertest/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "miltertest";
+  version = "1.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "flowerysong";
+    repo = "miltertest";
+    tag = "v${version}";
+    hash = "sha256-8KpuIR+UxRcJbb2pwKDOkSmyXovlyOa4DpeUDn1oK0Y=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "miltertest" ];
+
+  meta = {
+    description = "Pure python implementation of the milter protocol";
+    homepage = "https://github.com/flowerysong/miltertest";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ lucasbergman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 115f30770f75..c327f46069b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10465,6 +10465,8 @@ self: super: with self; {
 
   millheater = callPackage ../development/python-modules/millheater { };
 
+  miltertest = callPackage ../development/python-modules/miltertest { };
+
   mim-solvers = callPackage ../development/python-modules/mim-solvers { inherit (pkgs) mim-solvers; };
 
   minari = callPackage ../development/python-modules/minari { };
