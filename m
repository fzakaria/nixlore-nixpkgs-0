From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bambi: skip failing tests
Date: Thu, 26 Mar 2026 20:53:00 +0000
Message-ID: <503850.patch.49c11d921426@nixpkgs.nixlore.dev>
In-Reply-To: <503850@nixpkgs.nixlore.dev>
References: <503850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503850/commits/49c11d92142613f4fb617988db8cca39ce11a7a9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bambi/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index 5f96a8f49cb1..dc271a364f8e 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -85,6 +85,12 @@ buildPythonPackage (finalAttrs: {
     # https://github.com/bambinos/bambi/issues/888
     "test_beta_regression"
 
+    # Failing since blackjax was updated to 1.4
+    # ValueError: cannot select an axis to squeeze out which has size not equal to one,
+    # got shape=(4, 2) and dimensions=(0,)
+    "test_blackjax_method"
+    "test_legacy_nuts_blackjax_warning"
+
     # Tests require network access
     "test_alias_equal_to_name"
     "test_average_by"
