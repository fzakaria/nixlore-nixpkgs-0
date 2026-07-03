From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.aliyun-python-sdk-*: remove separate packages
Date: Fri, 03 Jul 2026 23:27:47 +0000
Message-ID: <538274.patch.cbbc4fc273d6@nixpkgs.nixlore.dev>
In-Reply-To: <538274@nixpkgs.nixlore.dev>
References: <538274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538274/commits/cbbc4fc273d68650bf5da2f482b042f56c2dcb85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aliyun-python-sdk-alimt/default.nix       | 37 -------------------
 .../aliyun-python-sdk-cdn/default.nix         | 32 ----------------
 .../aliyun-python-sdk-config/default.nix      | 32 ----------------
 .../aliyun-python-sdk-dbfs/default.nix        | 32 ----------------
 .../aliyun-python-sdk-iot/default.nix         | 32 ----------------
 .../aliyun-python-sdk-kms/default.nix         | 35 ------------------
 .../aliyun-python-sdk-sts/default.nix         | 32 ----------------
 7 files changed, 232 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aliyun-python-sdk-alimt/default.nix
 delete mode 100644 pkgs/development/python-modules/aliyun-python-sdk-cdn/default.nix
 delete mode 100644 pkgs/development/python-modules/aliyun-python-sdk-config/default.nix
 delete mode 100644 pkgs/development/python-modules/aliyun-python-sdk-dbfs/default.nix
 delete mode 100644 pkgs/development/python-modules/aliyun-python-sdk-iot/default.nix
 delete mode 100644 pkgs/development/python-modules/aliyun-python-sdk-kms/default.nix
 delete mode 100644 pkgs/development/python-modules/aliyun-python-sdk-sts/default.nix

diff --git a/pkgs/development/python-modules/aliyun-python-sdk-alimt/default.nix b/pkgs/development/python-modules/aliyun-python-sdk-alimt/default.nix
deleted file mode 100644
index ccb5ac809695..000000000000
--- a/pkgs/development/python-modules/aliyun-python-sdk-alimt/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  aliyun-python-sdk-core,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "aliyun-python-sdk-alimt";
-  version = "3.2.0";
-  pyproject = true;
-
-  # Upstream doesn't tag releases on Github
-  # https://github.com/aliyun/aliyun-openapi-python-sdk/issues/551
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-oz8PNY/j6xE7pY91F8O5ed2j02q8tFl1A/u9Q5fYbuA=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aliyun-python-sdk-core ];
-
-  # All components are stored in a mono repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "aliyunsdkalimt" ];
-
-  meta = {
-    description = "ALIMT module of Aliyun Python SDK";
-    homepage = "https://github.com/aliyun/aliyun-openapi-python-sdk";
-    changelog = "https://github.com/aliyun/aliyun-openapi-python-sdk/blob/master/aliyun-python-sdk-sts/ChangeLog.txt";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ erictapen ];
-  };
-}
diff --git a/pkgs/development/python-modules/aliyun-python-sdk-cdn/default.nix b/pkgs/development/python-modules/aliyun-python-sdk-cdn/default.nix
deleted file mode 100644
index e31774ecaf9e..000000000000
--- a/pkgs/development/python-modules/aliyun-python-sdk-cdn/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  aliyun-python-sdk-core,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "aliyun-python-sdk-cdn";
-  version = "3.8.8";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-LMCNvjV85TvdSM0OXean4dPzAiV8apVdRLTvUISOKec=";
-  };
-
-  propagatedBuildInputs = [ aliyun-python-sdk-core ];
-
-  # All components are stored in a mono repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "aliyunsdkcdn" ];
-
-  meta = {
-    description = "CDN module of Aliyun Python SDK";
-    homepage = "https://github.com/aliyun/aliyun-openapi-python-sdk";
-    changelog = "https://github.com/aliyun/aliyun-openapi-python-sdk/blob/master/aliyun-python-sdk-cdn/ChangeLog.txt";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/aliyun-python-sdk-config/default.nix b/pkgs/development/python-modules/aliyun-python-sdk-config/default.nix
deleted file mode 100644
index 393b73fb862d..000000000000
--- a/pkgs/development/python-modules/aliyun-python-sdk-config/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  aliyun-python-sdk-core,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "aliyun-python-sdk-config";
-  version = "2.2.14";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-drmk41/k/JJ6Zs6MrnMQa7xwpkO7MZEaSeyfm2QimKo=";
-  };
-
-  propagatedBuildInputs = [ aliyun-python-sdk-core ];
-
-  # All components are stored in a mono repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "aliyunsdkconfig" ];
-
-  meta = {
-    description = "Configuration module of Aliyun Python SDK";
-    homepage = "https://github.com/aliyun/aliyun-openapi-python-sdk";
-    changelog = "https://github.com/aliyun/aliyun-openapi-python-sdk/blob/master/aliyun-python-sdk-config/ChangeLog.txt";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/aliyun-python-sdk-dbfs/default.nix b/pkgs/development/python-modules/aliyun-python-sdk-dbfs/default.nix
deleted file mode 100644
index 9d1eaa867d42..000000000000
--- a/pkgs/development/python-modules/aliyun-python-sdk-dbfs/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  aliyun-python-sdk-core,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "aliyun-python-sdk-dbfs";
-  version = "2.0.7";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Kj6DfnXZq5ilE+vnZrAoZEhPDoNrMIs5p2OcBc24qXM=";
-  };
-
-  propagatedBuildInputs = [ aliyun-python-sdk-core ];
-
-  # All components are stored in a mono repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "aliyunsdkdbfs" ];
-
-  meta = {
-    description = "DBFS module of Aliyun Python SDK";
-    homepage = "https://github.com/aliyun/aliyun-openapi-python-sdk";
-    changelog = "https://github.com/aliyun/aliyun-openapi-python-sdk/blob/master/aliyun-python-sdk-dbfs/ChangeLog.txt";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/aliyun-python-sdk-iot/default.nix b/pkgs/development/python-modules/aliyun-python-sdk-iot/default.nix
deleted file mode 100644
index 2af3b7e26e20..000000000000
--- a/pkgs/development/python-modules/aliyun-python-sdk-iot/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  aliyun-python-sdk-core,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "aliyun-python-sdk-iot";
-  version = "8.59.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-v0jTMKtYrbEBVjHQokpWSlcJBALZFsuoYHq8wCP8w1E=";
-  };
-
-  propagatedBuildInputs = [ aliyun-python-sdk-core ];
-
-  # All components are stored in a mono repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "aliyunsdkiot" ];
-
-  meta = {
-    description = "IoT module of Aliyun Python SDK";
-    homepage = "https://github.com/aliyun/aliyun-openapi-python-sdk";
-    changelog = "https://github.com/aliyun/aliyun-openapi-python-sdk/blob/master/aliyun-python-sdk-iot/ChangeLog.txt";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/aliyun-python-sdk-kms/default.nix b/pkgs/development/python-modules/aliyun-python-sdk-kms/default.nix
deleted file mode 100644
index 8ef1e5b1d064..000000000000
--- a/pkgs/development/python-modules/aliyun-python-sdk-kms/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  aliyun-python-sdk-core,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "aliyun-python-sdk-kms";
-  version = "2.16.5";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-8yiooZ2D7LuWX/zg7B6ZMHVSFtEEY4zZXs02J1O4E7M=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aliyun-python-sdk-core ];
-
-  # All components are stored in a mono repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "aliyunsdkkms" ];
-
-  meta = {
-    description = "KMS module of Aliyun Python SDK";
-    homepage = "https://github.com/aliyun/aliyun-openapi-python-sdk";
-    changelog = "https://github.com/aliyun/aliyun-openapi-python-sdk/blob/master/aliyun-python-sdk-kms/ChangeLog.txt";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/development/python-modules/aliyun-python-sdk-sts/default.nix b/pkgs/development/python-modules/aliyun-python-sdk-sts/default.nix
deleted file mode 100644
index 6c28edbcdc3b..000000000000
--- a/pkgs/development/python-modules/aliyun-python-sdk-sts/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  aliyun-python-sdk-core,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "aliyun-python-sdk-sts";
-  version = "3.1.3";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Iv7bi60T+WbnEaH0Zi7te52zNEG8BapLD5GKoB4JuWc=";
-  };
-
-  propagatedBuildInputs = [ aliyun-python-sdk-core ];
-
-  # All components are stored in a mono repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "aliyunsdksts" ];
-
-  meta = {
-    description = "STS module of Aliyun Python SDK";
-    homepage = "https://github.com/aliyun/aliyun-openapi-python-sdk";
-    changelog = "https://github.com/aliyun/aliyun-openapi-python-sdk/blob/master/aliyun-python-sdk-sts/ChangeLog.txt";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
