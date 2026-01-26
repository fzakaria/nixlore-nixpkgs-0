From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ec2instanceconnectcli: move python module to pkgs/development/python-modules
Date: Mon, 26 Jan 2026 03:28:51 +0000
Message-ID: <483858.patch.af65b98ffd14@nixpkgs.nixlore.dev>
In-Reply-To: <483858@nixpkgs.nixlore.dev>
References: <483858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483858/commits/af65b98ffd1482135a842b9d8d5fa566f283cb8c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ec2instanceconnectcli/default.nix         | 35 +++++++++++++++++++
 .../ec2instanceconnectcli/default.nix         | 35 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 36 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/development/python-modules/ec2instanceconnectcli/default.nix
 delete mode 100644 pkgs/tools/virtualization/ec2instanceconnectcli/default.nix

diff --git a/pkgs/development/python-modules/ec2instanceconnectcli/default.nix b/pkgs/development/python-modules/ec2instanceconnectcli/default.nix
new file mode 100644
index 000000000000..860a747a7e69
--- /dev/null
+++ b/pkgs/development/python-modules/ec2instanceconnectcli/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  boto3,
+  cryptography,
+}:
+
+buildPythonPackage rec {
+  pname = "ec2instanceconnectcli";
+  version = "1.0.3";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/U59a6od0JI27VHX+Bvue/7tQy+iwU+g8yt9/GgdoH4=";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+    cryptography
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "ec2instanceconnectcli" ];
+
+  meta = {
+    description = "Command Line Interface for AWS EC2 Instance Connect";
+    homepage = "https://github.com/aws/aws-ec2-instance-connect-cli";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yurrriq ];
+  };
+}
diff --git a/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix b/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix
deleted file mode 100644
index 860a747a7e69..000000000000
--- a/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  boto3,
-  cryptography,
-}:
-
-buildPythonPackage rec {
-  pname = "ec2instanceconnectcli";
-  version = "1.0.3";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-/U59a6od0JI27VHX+Bvue/7tQy+iwU+g8yt9/GgdoH4=";
-  };
-
-  propagatedBuildInputs = [
-    boto3
-    cryptography
-  ];
-
-  # has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "ec2instanceconnectcli" ];
-
-  meta = {
-    description = "Command Line Interface for AWS EC2 Instance Connect";
-    homepage = "https://github.com/aws/aws-ec2-instance-connect-cli";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ yurrriq ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 32a882e7ddbf..db74541369a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4776,7 +4776,7 @@ self: super: with self; {
 
   ec2-metadata = callPackage ../development/python-modules/ec2-metadata { };
 
-  ec2instanceconnectcli = callPackage ../tools/virtualization/ec2instanceconnectcli { };
+  ec2instanceconnectcli = callPackage ../development/python-modules/ec2instanceconnectcli { };
 
   eccodes = toPythonModule (
     pkgs.eccodes.override {
