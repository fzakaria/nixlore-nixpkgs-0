From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.etils: skip failing test on darwin
Date: Mon, 03 Aug 2026 19:28:57 +0000
Message-ID: <548909.patch.a131740f03cd@nixpkgs.nixlore.dev>
In-Reply-To: <548909@nixpkgs.nixlore.dev>
References: <548909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548909/commits/a131740f03cd2407cdebe35a52962c2f44330354
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/etils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/etils/default.nix b/pkgs/development/python-modules/etils/default.nix
index 469e2365dc30..cca686975039 100644
--- a/pkgs/development/python-modules/etils/default.nix
+++ b/pkgs/development/python-modules/etils/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -139,6 +140,10 @@ buildPythonPackage (finalAttrs: {
     "test_array_spec_valid"
     "test_obj"
     "test_spec_like"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: assert '/tmp/to/something' == '/private/tmp/to/something'
+    "test_repr"
   ];
 
   disabledTestPaths = [
