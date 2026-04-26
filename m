From: "dz" <dzmitry@lahoda.pro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.cut-cross-entropy: add openmp on darwin
Date: Sun, 26 Apr 2026 16:41:29 +0000
Message-ID: <513735.patch.15279d71cff8@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735/commits/15279d71cff87a519105ee0eff974fb2f4d08770
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cut-cross-entropy/default.nix           | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
index 6b7ecf81b715..e511e1406739 100644
--- a/pkgs/development/python-modules/cut-cross-entropy/default.nix
+++ b/pkgs/development/python-modules/cut-cross-entropy/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  llvmPackages,
 
   # build-system
   setuptools,
@@ -46,6 +48,11 @@ buildPythonPackage {
     triton
   ];
 
+  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    # the way openmp is supported on darwin
+    llvmPackages.openmp
+  ];
+
   optional-dependencies = {
     transformers = [ transformers ];
     all = [
