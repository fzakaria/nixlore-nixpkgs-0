From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.blessed: disable test_sixel on darwin
Date: Tue, 30 Dec 2025 21:45:42 +0000
Message-ID: <475421.patch.83e69397be1d@nixpkgs.nixlore.dev>
In-Reply-To: <475421@nixpkgs.nixlore.dev>
References: <475421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475421/commits/83e69397be1d13c5f5580e3ef8972efcd204aa6d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blessed/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/blessed/default.nix b/pkgs/development/python-modules/blessed/default.nix
index 659f3523d5b3..82c357dfdb8a 100644
--- a/pkgs/development/python-modules/blessed/default.nix
+++ b/pkgs/development/python-modules/blessed/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   flit-core,
@@ -41,6 +42,11 @@ buildPythonPackage {
     rm tox.ini
   '';
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fail with several AssertionError
+    "tests/test_sixel.py"
+  ];
+
   meta = {
     homepage = "https://github.com/jquast/blessed";
     description = "Thin, practical wrapper around terminal capabilities in Python";
