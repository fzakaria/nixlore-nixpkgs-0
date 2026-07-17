From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyinfra: Fix build by relaxing dependencies
Date: Fri, 17 Jul 2026 20:03:39 +0000
Message-ID: <543042.patch.5126e8acb30a@nixpkgs.nixlore.dev>
In-Reply-To: <543042@nixpkgs.nixlore.dev>
References: <543042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543042/commits/5126e8acb30a344fdad27174c3414da73d8a7da2
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyinfra/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
index 4b4b5cdbaa0a..12fc72466a98 100644
--- a/pkgs/development/python-modules/pyinfra/default.nix
+++ b/pkgs/development/python-modules/pyinfra/default.nix
@@ -68,6 +68,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pyinfra" ];
 
+  pythonRelaxDeps = [
+    "paramiko"
+    "types-paramiko"
+  ];
+
   disabledTests = [
     # Test requires SSH binary
     "test_load_ssh_config"
