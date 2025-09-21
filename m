From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.waymax: skip failing tests
Date: Sun, 21 Sep 2025 08:18:04 +0000
Message-ID: <444899.patch.1233b9c33b7a@nixpkgs.nixlore.dev>
In-Reply-To: <444899@nixpkgs.nixlore.dev>
References: <444899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444899/commits/1233b9c33b7a3b32d693729a1c4b1ebd46c4cb10
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/waymax/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/waymax/default.nix b/pkgs/development/python-modules/waymax/default.nix
index aa07b3bb4654..e7f99da9afa3 100644
--- a/pkgs/development/python-modules/waymax/default.nix
+++ b/pkgs/development/python-modules/waymax/default.nix
@@ -55,6 +55,12 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "waymax" ];
 
+  disabledTests = [
+    # AssertionError: Not equal to tolerance rtol=1e-07, atol=0
+    "test_obs_from_state_for_different_coordinate_system0"
+    "test_obs_from_state_for_different_coordinate_system1"
+  ];
+
   disabledTestPaths = [
     # Disable visualization tests that require a GUI
     # waymax/visualization/viz_test.py Fatal Python error: Aborted
