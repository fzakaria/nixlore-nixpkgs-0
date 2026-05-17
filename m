From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.duckdb: propagate typing-extensions
Date: Sun, 17 May 2026 21:11:39 +0000
Message-ID: <521373.patch.eeaaa9d01b93@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/eeaaa9d01b937c3a6760c662b0244d348925a607
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/duckdb/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index 9736c5eeae5f..4ce00e36200a 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -18,6 +18,7 @@
   pytz,
   scikit-build-core,
   setuptools-scm,
+  typing-extensions,
   pytest-reraise,
   pytestCheckHook,
 }:
@@ -71,6 +72,10 @@ buildPythonPackage rec {
     openssl
   ];
 
+  dependencies = [
+    typing-extensions
+  ];
+
   optional-dependencies = {
     all = [
       # FIXME package adbc_driver_manager
