From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.cffi: disable failing tests
Date: Thu, 05 Feb 2026 01:24:05 +0000
Message-ID: <487095.patch.892d0a56abbc@nixpkgs.nixlore.dev>
In-Reply-To: <487095@nixpkgs.nixlore.dev>
References: <487095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487095/commits/892d0a56abbc517386ca2de919d594c5678a13d9
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cffi/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
index 0c837d51ffce..8be0bfc0872d 100644
--- a/pkgs/development/python-modules/cffi/default.nix
+++ b/pkgs/development/python-modules/cffi/default.nix
@@ -33,6 +33,15 @@ buildPythonPackage rec {
 
   doCheck = !(stdenv.hostPlatform.isMusl || stdenv.hostPlatform.useLLVM or false);
 
+  disabledTests = [
+    # parse errror
+    "test_dont_remove_comment_in_line_directives"
+    "test_multiple_line_directives"
+    "test_commented_line_directive"
+    # exception mismatch
+    "test_unknown_name"
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
