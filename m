From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.astropy: disable build-date-dependent irreproducible test
Date: Tue, 27 Oct 2026 00:03:29 +0000
Message-ID: <579447.patch.960a3a111e3d@nixpkgs.nixlore.dev>
In-Reply-To: <579447@nixpkgs.nixlore.dev>
References: <579447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579447/commits/960a3a111e3d98d7ba116fdb554202f60e1bda55
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/astropy/astropy/issues/20725

Assisted-by: Claude Opus 5.5 in Zoo Code, human review.
---
 pkgs/development/python-modules/astropy/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index 02291cdfef73..55bb4db82bb1 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -153,6 +153,14 @@ buildPythonPackage rec {
   pytestFlags = [
     "--hypothesis-profile=ci"
   ];
+  disabledTests = [
+    # Depends on the build date: Asserts that the IERS-B table bundled in
+    # `astropy-iers-data` covers `Time.now() - 300 days`, so it fails for any
+    # build more than 300 days after the end of that table.
+    # Tests run by nixpkgs should not be time-dependent for reproducibility.
+    # See https://github.com/astropy/astropy/issues/20725
+    "test_iers_b_out_of_range_handling"
+  ];
   postCheck = ''
     rm conftest.py
   '';
