From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sslstrip: 2.0 -> 5.0.0
Date: Sun, 15 Nov 2026 13:10:30 +0000
Message-ID: <588595.patch.10c09238cdd1@nixpkgs.nixlore.dev>
In-Reply-To: <588595@nixpkgs.nixlore.dev>
References: <588595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588595/commits/10c09238cdd12316c8d5dc43d1a827378be5c3c8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/L1ghtn1ng/sslstrip/releases/tag/5.0.0
---
 pkgs/by-name/ss/sslstrip/package.nix | 37 +++++++++++++---------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ss/sslstrip/package.nix b/pkgs/by-name/ss/sslstrip/package.nix
index 361b12d53361..6f165fc5e11b 100644
--- a/pkgs/by-name/ss/sslstrip/package.nix
+++ b/pkgs/by-name/ss/sslstrip/package.nix
@@ -6,44 +6,41 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "sslstrip";
-  version = "2.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "L1ghtn1ng";
     repo = "sslstrip";
     tag = finalAttrs.version;
-    hash = "sha256-iPWpbRmAUf0Yf5MDlpln1JLBxMIdmr/Ggk2ZGeQzm8s=";
+    hash = "sha256-FB3xebfJS+7gS9aO0+dLHXHofKrTkeILqPIRNq/66RM=";
   };
 
   postPatch = ''
-    # https://github.com/L1ghtn1ng/sslstrip/pull/58
-    substituteInPlace setup.py \
-      --replace-fail "README" "README.md"
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build==0.12.5" "uv_build"
   '';
 
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-  ];
+  pythonRelaxDeps = [ "brotli" ];
 
-  propagatedBuildInputs = with python3.pkgs; [
-    cryptography
-    pyopenssl
-    service-identity
-    twisted
-  ];
+  build-system = with python3.pkgs; [ uv-build ];
 
-  # Project has no test
-  doCheck = false;
+  dependencies =
+    with python3.pkgs;
+    [
+      brotli
+      twisted
+    ]
+    ++ twisted.optional-dependencies.tls;
 
-  pythonImportsCheck = [
-    "sslstrip"
-  ];
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "sslstrip" ];
 
   meta = {
     description = "Tool for exploiting SSL stripping attacks";
     homepage = "https://github.com/L1ghtn1ng/sslstrip";
-    changelog = "https://github.com/L1ghtn1ng/sslstrip/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/L1ghtn1ng/sslstrip/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "sslstrip";
