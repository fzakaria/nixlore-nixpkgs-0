From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mutf8: 1.0.6 -> 1.1.1
Date: Mon, 13 Jul 2026 20:14:04 +0000
Message-ID: <541585.patch.f70fccca5339@nixpkgs.nixlore.dev>
In-Reply-To: <541585@nixpkgs.nixlore.dev>
References: <541585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541585/commits/f70fccca5339387360c34c93a8bc1b02fbb584cd
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mutf8/default.nix          | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mutf8/default.nix b/pkgs/development/python-modules/mutf8/default.nix
index 5b0df9f9b3c7..f3f8d7bcd0ce 100644
--- a/pkgs/development/python-modules/mutf8/default.nix
+++ b/pkgs/development/python-modules/mutf8/default.nix
@@ -3,25 +3,31 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytest,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mutf8";
-  version = "1.0.6";
-  format = "setuptools";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "TkTech";
     repo = "mutf8";
-    rev = "v${version}";
-    hash = "sha256-4Ojn3t0EbOVdrYEiY8JegJuvW9sz8jt9tKFwOluiGQo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Vtfdik+g2jnadslfthGXJWJidzR1BJibod10Wla6lSg=";
   };
 
-  nativeCheckInputs = [ pytest ];
+  __structuredAttrs = true;
+
+  pyproject = true;
+  build-system = [ setuptools ];
 
+  nativeCheckInputs = [ pytest ];
   checkPhase = ''
+    runHook preCheck
     # Using pytestCheckHook results in test failures
     pytest
+    runHook postCheck
   '';
 
   pythonImportsCheck = [ "mutf8" ];
@@ -32,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
