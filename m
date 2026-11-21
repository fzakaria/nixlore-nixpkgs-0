From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python315Packages.commoncode: disable failing test
Date: Sat, 21 Nov 2026 22:09:00 +0000
Message-ID: <591501.patch.f771b69290c3@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/f771b69290c3ba1f41483168404c0f0c9dacdce0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/commoncode/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/commoncode/default.nix b/pkgs/development/python-modules/commoncode/default.nix
index f1ed3a8774b5..7683dddc55ef 100644
--- a/pkgs/development/python-modules/commoncode/default.nix
+++ b/pkgs/development/python-modules/commoncode/default.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   pytest-xdist,
   pytestCheckHook,
+  pythonAtLeast,
   requests,
   saneyaml,
   setuptools-scm,
@@ -55,6 +56,10 @@ buildPythonPackage (finalAttrs: {
     "test_walk_can_walk_non_utf8_path_from_unicode_path"
     "test_resource_iter_can_walk_non_utf8_path_from_unicode_path_with_dirs"
   ]
+  ++ lib.optionals (pythonAtLeast "3.15") [
+    # tarfile.SpecialFileError: '6-FIFOTYPE' is a special file
+    "test_get_type"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # expected result is tailored towards the quirks of upstream's
     # CI environment on darwin
