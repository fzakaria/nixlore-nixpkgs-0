From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.bc-detect-secrets: migrate to writableTmpDirAsHomeHook
Date: Tue, 12 Aug 2025 23:24:25 +0000
Message-ID: <433234.patch.d8957f9aa2f7@nixpkgs.nixlore.dev>
In-Reply-To: <433234@nixpkgs.nixlore.dev>
References: <433234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433234/commits/d8957f9aa2f7476d7da43b1772594c3a03caa537
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bc-detect-secrets/default.nix            | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bc-detect-secrets/default.nix b/pkgs/development/python-modules/bc-detect-secrets/default.nix
index 7b2ac902c50e..3a56e0e0e143 100644
--- a/pkgs/development/python-modules/bc-detect-secrets/default.nix
+++ b/pkgs/development/python-modules/bc-detect-secrets/default.nix
@@ -13,6 +13,7 @@
   responses,
   setuptools,
   unidiff,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -47,13 +48,10 @@ buildPythonPackage rec {
     pkgs.gitMinimal
     pytestCheckHook
     responses
+    writableTmpDirAsHomeHook
   ]
   ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTests = [
     # Tests are failing for various reasons (missing git repo, missing test data, etc.)
     "test_baseline_filters_out_known_secrets"
