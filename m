From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.autograd: don't test coverage
Date: Fri, 20 Mar 2026 16:21:28 +0000
Message-ID: <501669.patch.923eac67e6a0@nixpkgs.nixlore.dev>
In-Reply-To: <501669@nixpkgs.nixlore.dev>
References: <501669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501669/commits/923eac67e6a07733f7a6d43f0d7e6f08d8f3b30b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autograd/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/autograd/default.nix b/pkgs/development/python-modules/autograd/default.nix
index 9a86fb665e81..94308d30387f 100644
--- a/pkgs/development/python-modules/autograd/default.nix
+++ b/pkgs/development/python-modules/autograd/default.nix
@@ -10,7 +10,7 @@
   numpy,
 
   # tests
-  pytest-cov,
+  pytest-cov-stub,
   pytest-xdist,
   pytestCheckHook,
 }:
@@ -27,12 +27,17 @@ buildPythonPackage rec {
     hash = "sha256-k4rcalwznKS2QvmyTLra+ciWFifnILW/DDdB8D+clxQ=";
   };
 
+  postPatch = ''
+    # don't require pytest-cov
+    sed -i "/required_plugins/d" pyproject.toml
+  '';
+
   build-system = [ hatchling ];
 
   dependencies = [ numpy ];
 
   nativeCheckInputs = [
-    pytest-cov
+    pytest-cov-stub
     pytest-xdist
     pytestCheckHook
   ];
