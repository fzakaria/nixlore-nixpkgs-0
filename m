From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.rencode: fix build on aarch64-linux
Date: Sat, 23 Aug 2025 17:06:27 +0000
Message-ID: <436243.patch.454c7a68de7d@nixpkgs.nixlore.dev>
In-Reply-To: <436243@nixpkgs.nixlore.dev>
References: <436243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436243/commits/454c7a68de7db56d20509aadce8c9368f2721043
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/rencode/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/rencode/default.nix b/pkgs/development/python-modules/rencode/default.nix
index 0d8d495eb41c..b99cff73ea1e 100644
--- a/pkgs/development/python-modules/rencode/default.nix
+++ b/pkgs/development/python-modules/rencode/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   cython,
   poetry-core,
   setuptools,
@@ -20,6 +21,19 @@ buildPythonPackage rec {
     hash = "sha256-k2b6DoKwNeQBkmqSRXqaRTjK7CVX6IKuXCLG9lBdLLY=";
   };
 
+  patches = [
+    # backport fix for -msse being passed on aarch64-linux
+    (fetchpatch {
+      url = "https://github.com/aresch/rencode/commit/591b9f4d85d7e2d4f4e99441475ef15366389be2.patch";
+      hash = "sha256-KhfawtYa4CnYiVzBYdtMn/JRkeqCLJetHvLEm1YVOe4=";
+    })
+    # do not pass -march=native etc. on x86_64
+    (fetchpatch {
+      url = "https://github.com/aresch/rencode/commit/e7ec8ea718e73a8fee7dbc007c262e1584f7f94b.patch";
+      hash = "sha256-gNYjxBsMN1p4IAmutV73JF8yCj0iz3DIl7kg7WrBdbs=";
+    })
+  ];
+
   nativeBuildInputs = [
     poetry-core
     setuptools
