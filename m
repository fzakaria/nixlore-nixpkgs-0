From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-survival: fix tests.full eval error
Date: Sun, 06 Sep 2026 20:20:16 +0000
Message-ID: <560673.patch.2ee11b66852f@nixpkgs.nixlore.dev>
In-Reply-To: <560673@nixpkgs.nixlore.dev>
References: <560673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560673/commits/2ee11b66852fc7a487bf90daeeb2ed211a8300b4
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-survival/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
index 602357de643b..e49a81ab3ba8 100644
--- a/pkgs/development/python-modules/scikit-survival/default.nix
+++ b/pkgs/development/python-modules/scikit-survival/default.nix
@@ -112,9 +112,8 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = slowTests ++ flakyTests;
 
-  passthru.tests.full = finalAttrs.finalPackage.overridePythonAttrs (old: {
-    pname = old.pname + "-full-tests";
-    nativeCheckInputs = old.nativeCheckInputs ++ [ polars ];
+  passthru.tests.full = finalAttrs.finalPackage.overrideAttrs (old: {
+    nativeInstallCheckInputs = old.nativeInstallCheckInputs ++ [ polars ];
     disabledTests = flakyTests;
     disabledTestPaths = [ ];
   });
