From: "Philip Trauth" <philip.trauth@ost.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Added checks for complexipy
Date: Tue, 16 Dec 2025 23:26:16 +0000
Message-ID: <471486.patch.69023d2f310d@nixpkgs.nixlore.dev>
In-Reply-To: <471486@nixpkgs.nixlore.dev>
References: <471486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471486/commits/69023d2f310d4fc3f86d2e17f9d40a43876a7855
X-GitHub-Login: Drazhar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/complexipy/default.nix     | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/complexipy/default.nix b/pkgs/development/python-modules/complexipy/default.nix
index 87eee182fcab..6121cefe0eca 100644
--- a/pkgs/development/python-modules/complexipy/default.nix
+++ b/pkgs/development/python-modules/complexipy/default.nix
@@ -34,8 +34,28 @@ buildPythonPackage rec {
     maturinBuildHook
   ];
 
+  nativeCheckInputs = [
+    pytest
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    export PYTHONPATH="$out/${python.sitePackages}"
+    pytest ${src}/tests/main.py
+
+    # mirror upstream CLI test
+    export PATH="$out/bin:$PATH"
+    complexipy complexipy --failed
+
+    runHook postInstallCheck
+  '';
+
+  pythonImportsCheck = [ "complexipy" ];
+
   meta = {
-    description = "Blazingly fast cognitive complexity analysis for Python, written in Rust.";
+    description = "Blazingly fast cognitive complexity analysis for Python, written in Rust";
     homepage = "https://github.com/rohaquinlop/complexipy";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ traphi ];
