From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.pynng: override version
Date: Fri, 29 Aug 2025 20:24:16 +0000
Message-ID: <438375.patch.1f270079cfcd@nixpkgs.nixlore.dev>
In-Reply-To: <438375@nixpkgs.nixlore.dev>
References: <438375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438375/commits/1f270079cfcd4672c6e23ec4c19201fd757ea455
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynng/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
index e3eb55ec0967..40834e556e0f 100644
--- a/pkgs/development/python-modules/pynng/default.nix
+++ b/pkgs/development/python-modules/pynng/default.nix
@@ -18,29 +18,31 @@ let
     owner = "nanomsg";
     repo = "nng";
     tag = "v1.6.0";
-    sha256 = "sha256-Kq8QxPU6SiTk0Ev2IJoktSPjVOlAS4/e1PQvw2+e8UA=";
+    hash = "sha256-Kq8QxPU6SiTk0Ev2IJoktSPjVOlAS4/e1PQvw2+e8UA=";
   };
 
   mbedtls = fetchFromGitHub {
     owner = "ARMmbed";
     repo = "mbedtls";
     tag = "v3.5.1";
-    sha256 = "sha256-HxsHcGbSExp1aG5yMR/J3kPL4zqnmNoN5T5wfV3APaw=";
+    hash = "sha256-HxsHcGbSExp1aG5yMR/J3kPL4zqnmNoN5T5wfV3APaw=";
   };
 
 in
 buildPythonPackage {
   pname = "pynng";
   version = "0.8.1-unstable-2025-05-14";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codypiersall";
     repo = "pynng";
     rev = "2179328f8a858bbb3e177f66ac132bde4a5aa859";
-    sha256 = "sha256-TxIVcqc+4bro+krc1AWgLdZKGGuQ2D6kybHnv5z1oHg=";
+    hash = "sha256-TxIVcqc+4bro+krc1AWgLdZKGGuQ2D6kybHnv5z1oHg=";
   };
 
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.8.1";
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -69,9 +71,7 @@ buildPythonPackage {
     pytest-asyncio
   ];
 
-  pythonImportsCheck = [
-    "pynng"
-  ];
+  pythonImportsCheck = [ "pynng" ];
 
   meta = {
     description = "Python bindings for Nanomsg Next Generation";
