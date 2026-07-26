From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaralyzer: relax chardet
Date: Sun, 26 Jul 2026 11:24:22 +0000
Message-ID: <545917.patch.19cc5f39052b@nixpkgs.nixlore.dev>
In-Reply-To: <545917@nixpkgs.nixlore.dev>
References: <545917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545917/commits/19cc5f39052bdc625e08a5a0cbcb7a6a5cddc990
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaralyzer/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yaralyzer/package.nix b/pkgs/by-name/ya/yaralyzer/package.nix
index 89aecdff8c00..14af13386f1a 100644
--- a/pkgs/by-name/ya/yaralyzer/package.nix
+++ b/pkgs/by-name/ya/yaralyzer/package.nix
@@ -17,6 +17,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-ze6s/XCxW/Lf5fiFEI8tmgd5DRAPVD6Z9Xo/ayI5fAc=";
   };
 
+  pythonRelaxDeps = [
+    "chardet"
+    "rich"
+  ];
+
   build-system = with python3.pkgs; [ poetry-core ];
 
   dependencies = with python3.pkgs; [
@@ -27,8 +32,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     yara-python
   ];
 
-  pythonRelaxDeps = [ "rich" ];
-
   pythonImportsCheck = [ "yaralyzer" ];
 
   passthru = {
