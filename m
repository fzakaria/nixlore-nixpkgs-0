From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ymodem: init at 1.5.1
Date: Tue, 14 Oct 2025 08:44:38 +0000
Message-ID: <451903.patch.d64ff95ccacc@nixpkgs.nixlore.dev>
In-Reply-To: <451903@nixpkgs.nixlore.dev>
References: <451903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451903/commits/d64ff95ccaccd261b53fad24a3de1c1e4b99b48f
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../python-modules/ymodem/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/ymodem/default.nix

diff --git a/pkgs/development/python-modules/ymodem/default.nix b/pkgs/development/python-modules/ymodem/default.nix
new file mode 100644
index 000000000000..718805bd42c6
--- /dev/null
+++ b/pkgs/development/python-modules/ymodem/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  ordered-set,
+  pyserial,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "ymodem";
+  version = "1.5.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5Dc81sjSlilJXb/92e0Yewfyc4EjHVXToTcCUyDVzmc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    ordered-set
+    pyserial
+  ];
+
+  # Module has no test
+  doCheck = false;
+
+  pythonImportsCheck = [ "ymodem" ];
+
+  meta = {
+    description = "YMODEM protocol implementation for Python";
+    homepage = "https://github.com/alexwoo1900/ymodem";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "ymodem";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8eb2ed8fda8a..ed269577ba22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20476,6 +20476,8 @@ self: super: with self; {
 
   yfinance = callPackage ../development/python-modules/yfinance { };
 
+  ymodem = callPackage ../development/python-modules/ymodem { };
+
   yoda = toPythonModule (pkgs.yoda.override { python3 = python; });
 
   yolink-api = callPackage ../development/python-modules/yolink-api { };
