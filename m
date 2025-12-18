From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.dm-sonnet: only collect tests under sonnet/
Date: Thu, 18 Dec 2025 20:09:34 +0000
Message-ID: <472153.patch.486f894778e3@nixpkgs.nixlore.dev>
In-Reply-To: <472153@nixpkgs.nixlore.dev>
References: <472153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472153/commits/486f894778e397ba891a22b3a7325ebdbd0898bb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dm-sonnet/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
index 7b201bffdb70..a113283d5591 100644
--- a/pkgs/development/python-modules/dm-sonnet/default.nix
+++ b/pkgs/development/python-modules/dm-sonnet/default.nix
@@ -67,6 +67,12 @@ buildPythonPackage rec {
     export TF_USE_LEGACY_KERAS=True
   '';
 
+  enabledTestPaths = [
+    # Prevent collecting docs/ext/link_tf_api_test.py which fails with:
+    # ModuleNotFoundError: No module named 'docs.ext'
+    "sonnet"
+  ];
+
   disabledTests = [
     # AssertionError: 2 != 0 : 2 doctests failed
     "test_doctest_sonnet.functional"
