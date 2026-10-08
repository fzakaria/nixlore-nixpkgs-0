From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Package.honcho-ai: init at 2.5.1
Date: Thu, 08 Oct 2026 05:13:56 +0000
Message-ID: <571613.patch.4d09e5f2f3d7@nixpkgs.nixlore.dev>
In-Reply-To: <571613@nixpkgs.nixlore.dev>
References: <571613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571613/commits/4d09e5f2f3d784530879da5116fe7d8a05721e19
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/honcho-ai/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/honcho-ai/default.nix

diff --git a/pkgs/development/python-modules/honcho-ai/default.nix b/pkgs/development/python-modules/honcho-ai/default.nix
new file mode 100644
index 000000000000..d7e09dc83191
--- /dev/null
+++ b/pkgs/development/python-modules/honcho-ai/default.nix
@@ -0,0 +1,45 @@
+{
+  # Basic
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  # Build system
+  setuptools,
+  wheel,
+  # Dependencies
+  httpx,
+  pydantic,
+}:
+
+buildPythonPackage rec {
+  pname = "honcho-ai";
+  version = "2.5.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "honcho_ai";
+    inherit version;
+    hash = "sha256-YWlzHHb4MpivzwgAV7pndOtnnlqrHeS3S7OiceGp3eM=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    httpx
+    pydantic
+  ];
+
+  pythonImportsCheck = [ "honcho" ];
+
+  meta = with lib; {
+    description = "Python SDK for AI memory platform Honcho";
+    homepage = "https://github.com/plastic-labs/honcho";
+    license = licenses.asl20;
+    maintainers = with lib.maintainers; [ thattemperature ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0bab3400bde4..003bd9c6029d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7773,6 +7773,8 @@ self: super: with self; {
 
   homf = callPackage ../development/python-modules/homf { };
 
+  honcho-ai = callPackage ../development/python-modules/honcho-ai { };
+
   hoomd-blue = callPackage ../development/python-modules/hoomd-blue { };
 
   hopcroftkarp = callPackage ../development/python-modules/hopcroftkarp { };
