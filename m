From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amazon-kclpy: drop
Date: Fri, 03 Oct 2025 12:42:59 +0000
Message-ID: <448226.patch.27881cdb9be2@nixpkgs.nixlore.dev>
In-Reply-To: <448226@nixpkgs.nixlore.dev>
References: <448226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448226/commits/27881cdb9be21e0f9d5d4ecb4b2c4be867bd88a4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 .../python-modules/amazon-kclpy/default.nix   | 50 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/amazon-kclpy/default.nix

diff --git a/pkgs/development/python-modules/amazon-kclpy/default.nix b/pkgs/development/python-modules/amazon-kclpy/default.nix
deleted file mode 100644
index 3c039de4dbab..000000000000
--- a/pkgs/development/python-modules/amazon-kclpy/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  setuptools,
-  mock,
-  boto3,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "amazon-kclpy";
-  version = "3.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "awslabs";
-    repo = "amazon-kinesis-client-python";
-    tag = "v${version}";
-    hash = "sha256-nboEZwRlhbr176H4b6ESm3LfVZCoKz3yKrQptERsLgg=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "remove-deprecated-boto.patch";
-      url = "https://github.com/awslabs/amazon-kinesis-client-python/commit/bd2c442cdd1b0e2c99d3471c1d3ffcc9161a7c42.patch";
-      hash = "sha256-5W0qItDGjx1F6IllzLH57XCpToKrAu9mTbzv/1wMXuY=";
-    })
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    mock
-    boto3
-  ];
-
-  pythonImportsCheck = [ "amazon_kclpy" ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = with lib; {
-    description = "Amazon Kinesis Client Library for Python";
-    homepage = "https://github.com/awslabs/amazon-kinesis-client-python";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ psyanticy ];
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f17434b17512..567736c2b08c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -73,6 +73,7 @@ mapAliases ({
   aiosenseme = throw "aiosenseme has been removed, because it does no longer work with the latest firmware and has become unmaintained"; # Added 2023-07-05
   aioquic-mitmproxy = throw "aioquic-mitmproxy has been removed because mitmproxy no longer uses it"; # Added 2024-01-16
   amazon_kclpy = amazon-kclpy; # added 2023-08-08
+  amazon-kclpy = throw "amazon-kclpy has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   ambiclimate = throw "ambiclimate has been removed, because the service has been terminated after 2024-03-31."; # Added 2024-06-07
   ambee = throw "ambee has been removed because the upstream repository was archived in 2022"; # Added 2024-10-04
   amiibo-py = throw "amiibo-py has been removed because the upstream repository was removed"; # Added 2025-01-13
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1dd003ebee66..73ecf522b38d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -651,8 +651,6 @@ self: super: with self; {
 
   amazon-ion = callPackage ../development/python-modules/amazon-ion { };
 
-  amazon-kclpy = callPackage ../development/python-modules/amazon-kclpy { };
-
   amberelectric = callPackage ../development/python-modules/amberelectric { };
 
   amcrest = callPackage ../development/python-modules/amcrest { };
