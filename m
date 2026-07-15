From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlflow: allow pandas 3
Date: Wed, 15 Jul 2026 00:22:04 +0000
Message-ID: <542004.patch.b4f4906389a5@nixpkgs.nixlore.dev>
In-Reply-To: <542004@nixpkgs.nixlore.dev>
References: <542004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542004/commits/b4f4906389a5a5159baa7123be0eb4c97c43a10f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlflow/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 45725a423f68..8f204d225b39 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -50,8 +50,11 @@ buildPythonPackage (finalAttrs: {
     patch -p1 -d "$out/lib/python"*/site-packages < ${./subprocess-pythonpath.patch}
   '';
 
+  # 3.14.0 dependency check fails with pandas >= 3.0. But the code changes required are minimal
+  # (strings are now `str` instead of `numpy.object`.)
   pythonRelaxDeps = [
     "cryptography"
+    "pandas"
   ];
 
   dependencies = [
