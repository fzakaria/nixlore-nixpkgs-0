From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.funsor: fix build
Date: Thu, 22 Oct 2026 20:08:24 +0000
Message-ID: <577519.patch.92a6cffbc31e@nixpkgs.nixlore.dev>
In-Reply-To: <577519@nixpkgs.nixlore.dev>
References: <577519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577519/commits/92a6cffbc31ecf0d75770d006384ede9574a3ae8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/funsor/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/funsor/default.nix b/pkgs/development/python-modules/funsor/default.nix
index 4c57b7fbb58c..430e5df516bc 100644
--- a/pkgs/development/python-modules/funsor/default.nix
+++ b/pkgs/development/python-modules/funsor/default.nix
@@ -47,6 +47,14 @@ buildPythonPackage (finalAttrs: {
     ./torch-arg-constraints-property.patch
   ];
 
+  # `torch.cholesky` and `Tensor.cholesky` were removed in torch 2.14
+  postPatch = ''
+    substituteInPlace test/pyro/test_convert.py test/pyro/test_hmm.py \
+      --replace-fail "torch.cholesky(cov)" "torch.linalg.cholesky(cov)"
+    substituteInPlace test/test_gaussian.py \
+      --replace-fail "u = x.cholesky()" "u = torch.linalg.cholesky(x)"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -76,6 +84,11 @@ buildPythonPackage (finalAttrs: {
     export FUNSOR_BACKEND=torch
   '';
 
+  pytestFlags = [
+    # FutureWarning: `torch.jit.trace` is not supported in Python 3.14+ and may break.
+    "-Wignore:`torch.jit.:FutureWarning"
+  ];
+
   pythonImportsCheck = [ "funsor" ];
 
   meta = {
