From: "Alexander Bantyev" <balsoft@balsoft.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-prctl: fix build on aarch64 by disabling test
Date: Sat, 14 Nov 2026 14:54:51 +0000
Message-ID: <588214.patch.4fd0abd3dcc9@nixpkgs.nixlore.dev>
In-Reply-To: <588214@nixpkgs.nixlore.dev>
References: <588214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588214/commits/4fd0abd3dcc9851fbf03cf562a3f0c1812856dce
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-prctl/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-prctl/default.nix b/pkgs/development/python-modules/python-prctl/default.nix
index 996c2f30bf25..71577a137b96 100644
--- a/pkgs/development/python-modules/python-prctl/default.nix
+++ b/pkgs/development/python-modules/python-prctl/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   buildPythonPackage,
   fetchPypi,
@@ -44,7 +45,10 @@ buildPythonPackage rec {
     # This will fail if prctl(PR_SET_SPECULATION_CTRL, PR_SPEC_FORCE_DISABLE)
     # has been set system-wide, even outside the sandbox
     "test_speculation_ctrl"
-  ];
+  ]
+  # get_tsc doesn't actually raise OSError
+  # The test has an "untested" comment, presumably it's just incorrect
+  ++ lib.optional stdenv.isAarch64 "test_tsc";
 
   meta = {
     description = "Python(ic) interface to the linux prctl syscall";
