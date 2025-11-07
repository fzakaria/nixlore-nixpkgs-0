From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ratarmountcore: 1.1.2 -> 1.2.0
Date: Fri, 07 Nov 2025 07:27:43 +0000
Message-ID: <459393.patch.415cc17977d2@nixpkgs.nixlore.dev>
In-Reply-To: <459393@nixpkgs.nixlore.dev>
References: <459393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459393/commits/415cc17977d2ad65700d9d916aa29f81ed39cb06
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ratarmountcore/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
index c0d4e5c06dc0..6d58df799e1a 100644
--- a/pkgs/development/python-modules/ratarmountcore/default.nix
+++ b/pkgs/development/python-modules/ratarmountcore/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "ratarmountcore";
-  version = "1.1.2";
+  version = "1.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "mxmlnkn";
     repo = "ratarmount";
     tag = "v${version}";
-    hash = "sha256-8DjmYYTb0BR5KvtSeI2s7VtYdbRSI+QCjhZfDwqnk3M=";
+    hash = "sha256-X7P06+wsK+Zli0t/T+8ybHz737xz94xbVwaUHoqbn/o=";
     fetchSubmodules = true;
   };
 
@@ -71,14 +71,14 @@ buildPythonPackage rec {
     # on a system with 96 GB RAM. In order to avoid build errors on "low"-memory systems, this
     # test is disabled for now.
     "tests/test_BlockParallelReaders.py"
+    # ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
+    "tests/test_AutoMountLayer.py"
   ];
 
+  # Tests with issues
   disabledTests = [
-    # Tests with issues
-    "test_file_versions"
     "test_stream_compressed"
     "test_chimera_file"
-    "test_URLContextManager"
     "test_URL"
   ];
 
