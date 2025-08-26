From: "Tom Alexander" <tom@fizz.buzz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cysystemd: init at 2.0.1
Date: Tue, 26 Aug 2025 01:14:05 +0000
Message-ID: <436966.patch.8151a47a9d9a@nixpkgs.nixlore.dev>
In-Reply-To: <436966@nixpkgs.nixlore.dev>
References: <436966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436966/commits/8151a47a9d9ac6562c56ed8afef66377879e2591
X-GitHub-Login: tomalexander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cysystemd is a python library for interacting with systemd. It is being added as a dependency of amd-debug-tools.
---
 .../python-modules/cysystemd/default.nix      | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/cysystemd/default.nix

diff --git a/pkgs/development/python-modules/cysystemd/default.nix b/pkgs/development/python-modules/cysystemd/default.nix
new file mode 100644
index 000000000000..41d60c652c61
--- /dev/null
+++ b/pkgs/development/python-modules/cysystemd/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  pkgs,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  cython,
+  pkg-config,
+  setuptools,
+}:
+
+let
+  version = "2.0.1";
+in
+buildPythonPackage {
+  pname = "cysystemd";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mosquito";
+    repo = "cysystemd";
+    tag = version;
+    hash = "sha256-K2SlTRPuFRvKUlWovWrS1BrbSBUF5FOI3aNC0FiCNfI=";
+  };
+
+  disabled = pythonOlder "3.6";
+
+  build-system = [
+    setuptools
+    cython
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [ pkgs.systemd ];
+
+  pythonImportsCheck = [ "cysystemd" ];
+
+  meta = {
+    description = "systemd wrapper on Cython";
+    homepage = "https://github.com/mosquito/cysystemd";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 868443a35ce2..d72bd3708592 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3278,6 +3278,8 @@ self: super: with self; {
 
   cysignals = callPackage ../development/python-modules/cysignals { };
 
+  cysystemd = callPackage ../development/python-modules/cysystemd { };
+
   cython = callPackage ../development/python-modules/cython { };
 
   cython-test-exception-raiser =
