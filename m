From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.fastavro: 1.12.1 -> 1.12.2
Date: Tue, 18 Aug 2026 19:12:25 +0000
Message-ID: <554025.patch.126e128f1a71@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/126e128f1a715eba7c4ac9710bd2d329b0f7436a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastavro/fastavro/compare/1.12.1...1.12.2

Changelog: https://github.com/fastavro/fastavro/blob/1.12.2/ChangeLog
---
 .../development/python-modules/fastavro/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
index c344a09d0c12..dd7d4eddde2e 100644
--- a/pkgs/development/python-modules/fastavro/default.nix
+++ b/pkgs/development/python-modules/fastavro/default.nix
@@ -8,22 +8,23 @@
   pandas,
   pytestCheckHook,
   python-dateutil,
+  pythonOlder,
+  backports-zstd,
   cramjam,
   setuptools,
   zlib-ng,
-  zstandard,
 }:
 
 buildPythonPackage rec {
   pname = "fastavro";
-  version = "1.12.1";
+  version = "1.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastavro";
     repo = "fastavro";
     tag = version;
-    hash = "sha256-r/zaQ44ZPuSR1HxaqxD26kZPWREhmKP+oTOSa5QCEU4=";
+    hash = "sha256-UeOfYM03Htqrh+lpBKWiAPgZTv63jpO/FZZRMSgW5Ug=";
   };
 
   preBuild = ''
@@ -39,10 +40,12 @@ buildPythonPackage rec {
     codecs = [
       cramjam
       lz4
-      zstandard
+    ]
+    ++ lib.optionals (pythonOlder "3.14") [
+      backports-zstd
     ];
     snappy = [ cramjam ];
-    zstandard = [ zstandard ];
+    zstandard = lib.optionals (pythonOlder "3.,14") [ backports-zstd ];
     lz4 = [ lz4 ];
   };
 
