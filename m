From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deal-solver: disable failing tests on python 3.14
Date: Thu, 23 Apr 2026 12:34:08 +0000
Message-ID: <512759.patch.5d2edb7af9a5@nixpkgs.nixlore.dev>
In-Reply-To: <512759@nixpkgs.nixlore.dev>
References: <512759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512759/commits/5d2edb7af9a5f1f39a5772ff7adfc31be6c839db
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deal-solver/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/deal-solver/default.nix b/pkgs/development/python-modules/deal-solver/default.nix
index 620e8b995cfe..c0cdb95e02bd 100644
--- a/pkgs/development/python-modules/deal-solver/default.nix
+++ b/pkgs/development/python-modules/deal-solver/default.nix
@@ -48,6 +48,8 @@ buildPythonPackage rec {
     "test_expr_asserts_ok"
     "test_fuzz_math_floats"
     "test_model_skip_helpers2"
+    # test does not pass on python314 because an error message has changed
+    "test_type_error__table"
   ];
 
   meta = {
