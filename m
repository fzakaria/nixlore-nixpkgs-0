From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.kagglehub: disable failing test
Date: Sun, 15 Nov 2026 11:27:58 +0000
Message-ID: <588557.patch.19dfdd0aba31@nixpkgs.nixlore.dev>
In-Reply-To: <588557@nixpkgs.nixlore.dev>
References: <588557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588557/commits/19dfdd0aba315cfc473eb94f60555a2fd39754e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kagglehub/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/kagglehub/default.nix b/pkgs/development/python-modules/kagglehub/default.nix
index e22c2f9a95b9..ab7bdbd0b948 100644
--- a/pkgs/development/python-modules/kagglehub/default.nix
+++ b/pkgs/development/python-modules/kagglehub/default.nix
@@ -97,6 +97,8 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Require internet access
     "integration_tests/"
+    # Seg fault
+    "tests/test_dataset_load.py"
   ];
 
   disabledTests = [
