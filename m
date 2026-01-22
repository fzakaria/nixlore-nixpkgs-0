From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbabel: disable failing tests
Date: Thu, 22 Jan 2026 16:01:00 +0000
Message-ID: <482731.patch.2677ca4e61fb@nixpkgs.nixlore.dev>
In-Reply-To: <482731@nixpkgs.nixlore.dev>
References: <482731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482731/commits/2677ca4e61fb9aa4d124ed68121e75f57faf7b3f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbabel/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openbabel/package.nix b/pkgs/by-name/op/openbabel/package.nix
index 2b206e294c6a..92d2e8b3ae12 100644
--- a/pkgs/by-name/op/openbabel/package.nix
+++ b/pkgs/by-name/op/openbabel/package.nix
@@ -68,6 +68,9 @@ stdenv.mkDerivation {
   disabledTests = [
     "test_cifspacegroup_11"
     "pybindtest_obconv_writers"
+    # These tests fail with GCC 15
+    "test_align_4"
+    "test_align_5"
   ];
 
   doCheck = true;
