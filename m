From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genxword: 2.1.0 -> 2.2.0
Date: Sun, 31 Aug 2025 03:44:12 +0000
Message-ID: <438795.patch.0921ae2c96ee@nixpkgs.nixlore.dev>
In-Reply-To: <438795@nixpkgs.nixlore.dev>
References: <438795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438795/commits/0921ae2c96eed6700b2af985f60fbff238ed839e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/riverrun/genxword/compare/v2.1.0...v2.2.0
---
 pkgs/by-name/ge/genxword/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ge/genxword/package.nix b/pkgs/by-name/ge/genxword/package.nix
index a65408897ee8..31a9e06b78a0 100644
--- a/pkgs/by-name/ge/genxword/package.nix
+++ b/pkgs/by-name/ge/genxword/package.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "genxword";
-  version = "2.1.0";
-  format = "pyproject";
+  version = "2.2.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "riverrun";
     repo = "genxword";
-    rev = "v${version}";
-    sha256 = "17h8saja45bv612yk0pra9ncbp2mjnx5n10q25nqhl765ks4bmb5";
+    tag = "v${version}";
+    hash = "sha256-vzzkXfMnkeTFQmTNAfCIKqVVNm1I6GSfRV1lwGmLj6Y=";
   };
 
   nativeBuildInputs = [
@@ -50,10 +50,11 @@ python3.pkgs.buildPythonApplication rec {
   # there are no tests
   doCheck = false;
 
-  meta = with lib; {
-    inherit (src.meta) homepage;
+  meta = {
+    homepage = "https://github.com/riverrun/genxword";
     description = "Crossword generator";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dotlambda ];
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "genxword";
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
