From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbom: 0.1.0-unstable-2026-01-21 -> 0.1.1
Date: Sat, 29 Aug 2026 00:10:15 +0000
Message-ID: <557557.patch.5adc3fe01521@nixpkgs.nixlore.dev>
In-Reply-To: <557557@nixpkgs.nixlore.dev>
References: <557557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557557/commits/5adc3fe0152193b55edb681f4f81001a6cb4ceb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbom/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qb/qbom/package.nix b/pkgs/by-name/qb/qbom/package.nix
index 22a04b0b9470..e4000129c0c3 100644
--- a/pkgs/by-name/qb/qbom/package.nix
+++ b/pkgs/by-name/qb/qbom/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "qbom";
-  version = "0.1.0-unstable-2026-01-21";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "csnp";
     repo = "qbom";
-    rev = "817414c311faac8da99042be82d9449019a8e9f9";
-    hash = "sha256-qTcNoQZkcTaHQyZ0Lqbt1XlXsV15+tOcv7f+K7ydqmw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mYxP9RZB92i6qszWkXnLb+jRpT1G1g+Ea1lD770otIA=";
   };
 
   build-system = with python3.pkgs; [ hatchling ];
@@ -38,6 +38,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   nativeCheckInputs = with python3.pkgs; [
+    jsonschema
     pytest-cov-stub
     pytestCheckHook
     writableTmpDirAsHomeHook
@@ -48,6 +49,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Quantum Bill of Materials (QBOM) tool";
     homepage = "https://github.com/csnp/qbom";
+    changelog = "https://github.com/csnp/qbom/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "qbom";
