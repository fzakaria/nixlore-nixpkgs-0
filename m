From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-rust: fix passthru.tests.pyo3 eval
Date: Sat, 17 Jan 2026 14:50:26 +0000
Message-ID: <481046.patch.84883721f4df@nixpkgs.nixlore.dev>
In-Reply-To: <481046@nixpkgs.nixlore.dev>
References: <481046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481046/commits/84883721f4dfc611180a4014d9891a91481cca70
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails to build.
---
 pkgs/development/python-modules/setuptools-rust/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
index 8f340085ca07..a13c0e7be526 100644
--- a/pkgs/development/python-modules/setuptools-rust/default.nix
+++ b/pkgs/development/python-modules/setuptools-rust/default.nix
@@ -59,7 +59,6 @@ buildPythonPackage rec {
 
   passthru.tests = {
     pyo3 = maturin.tests.pyo3.override {
-      format = "setuptools";
       buildAndTestSubdir = null;
 
       nativeBuildInputs = [
