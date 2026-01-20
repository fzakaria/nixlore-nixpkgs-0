From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.csvw: remove superfluous pythonAtLeast
Date: Tue, 20 Jan 2026 06:52:50 +0000
Message-ID: <481858.patch.7310a22de59f@nixpkgs.nixlore.dev>
In-Reply-To: <481858@nixpkgs.nixlore.dev>
References: <481858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481858/commits/7310a22de59f823c0722755850d4bc3336ebc651
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/csvw/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/csvw/default.nix b/pkgs/development/python-modules/csvw/default.nix
index c5ce235b251e..8bccfd9f3d85 100644
--- a/pkgs/development/python-modules/csvw/default.nix
+++ b/pkgs/development/python-modules/csvw/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
   attrs,
   isodate,
   python-dateutil,
@@ -43,8 +42,6 @@ buildPythonPackage rec {
     # this test is flaky on darwin because it depends on the resolution of filesystem mtimes
     # https://github.com/cldf/csvw/blob/45584ad63ff3002a9b3a8073607c1847c5cbac58/tests/test_db.py#L257
     "test_write_file_exists"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.10") [
     # https://github.com/cldf/csvw/issues/58
     "test_roundtrip_escapechar"
     "test_escapequote_escapecharquotechar_final"
