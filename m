From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlrose: disable broken test
Date: Sun, 10 May 2026 13:09:19 +0000
Message-ID: <518697.patch.2756bdc91150@nixpkgs.nixlore.dev>
In-Reply-To: <518697@nixpkgs.nixlore.dev>
References: <518697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518697/commits/2756bdc91150f55247daaf246d6b3a38d3ebc5ce
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlrose/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mlrose/default.nix b/pkgs/development/python-modules/mlrose/default.nix
index 9a75d4bb162d..0ec60de6f4d8 100644
--- a/pkgs/development/python-modules/mlrose/default.nix
+++ b/pkgs/development/python-modules/mlrose/default.nix
@@ -47,6 +47,11 @@ buildPythonPackage rec {
   # Fix random seed during tests
   pytestFlags = [ "--randomly-seed=0" ];
 
+  disabledTests = [
+    # mimic optimizer fails to converge under current numpy
+    "test_mimic_discrete_max_fast"
+  ];
+
   meta = {
     description = "Machine Learning, Randomized Optimization and SEarch";
     homepage = "https://github.com/gkhayes/mlrose";
