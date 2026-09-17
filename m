From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/40] python3Packages.linearmodels: disable tests with duplicate parameterization IDs
Date: Thu, 17 Sep 2026 21:42:33 +0000
Message-ID: <564353.patch.38246f04ae0e@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/38246f04ae0e1f2ea67d08ffcb806cf61da07545
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linearmodels/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/linearmodels/default.nix b/pkgs/development/python-modules/linearmodels/default.nix
index 5e5bceb6daf8..603818e79e8e 100644
--- a/pkgs/development/python-modules/linearmodels/default.nix
+++ b/pkgs/development/python-modules/linearmodels/default.nix
@@ -74,6 +74,10 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Skip long-running tests
     "linearmodels/tests/panel/test_panel_ols.py"
+
+    # Duplicate parametrization IDs detected, but strict_parametrization_ids is set
+    "linearmodels/tests/system"
+    "linearmodels/tests/panel"
   ];
 
   meta = {
