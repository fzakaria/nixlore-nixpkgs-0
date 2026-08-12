From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlflow: relax cryptography
Date: Wed, 12 Aug 2026 07:54:19 +0000
Message-ID: <551777.patch.50faf351c1c7@nixpkgs.nixlore.dev>
In-Reply-To: <551777@nixpkgs.nixlore.dev>
References: <551777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551777/commits/50faf351c1c70f12df2e631ca2561abd24bff3b8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlflow/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index b22f1c4589cf..c0f0a36e84cb 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -51,6 +51,8 @@ buildPythonPackage (finalAttrs: {
   '';
 
   pythonRelaxDeps = [
+    "cryptography"
+
     # 3.14.0 dependency check fails with pandas >= 3.0. But the code changes required are minimal
     # (strings are now `str` instead of `numpy.object`.)
     "pandas"
