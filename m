From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-tts: 1.1.1 -> 2.0.0
Date: Tue, 21 Apr 2026 10:47:26 +0000
Message-ID: <512051.patch.d3c143b63fd6@nixpkgs.nixlore.dev>
In-Reply-To: <512051@nixpkgs.nixlore.dev>
References: <512051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512051/commits/d3c143b63fd6c31860632021ca18f7b57cf19e74
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kyutai-labs/pocket-tts/compare/v1.1.1...v2.0.0

Changelog: https://github.com/kyutai-labs/pocket-tts/releases/tag/v2.0.0
---
 pkgs/development/python-modules/pocket-tts/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pocket-tts/default.nix b/pkgs/development/python-modules/pocket-tts/default.nix
index 12bdc0787598..47da5a38b838 100644
--- a/pkgs/development/python-modules/pocket-tts/default.nix
+++ b/pkgs/development/python-modules/pocket-tts/default.nix
@@ -25,18 +25,20 @@
 
   # optional-dependencies
   soundfile,
+  torchao,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pocket-tts";
-  version = "1.1.1";
+  version = "2.0.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kyutai-labs";
     repo = "pocket-tts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Y/q/6Ti/oTyOgRzK+UT+LSM/iH3RGey+XojxbPvPS0=";
+    hash = "sha256-NbqL75EOS262L1km89raKXhgQVVOfi5yFP5Y4APH3yw=";
   };
 
   build-system = [
@@ -69,6 +71,9 @@ buildPythonPackage (finalAttrs: {
     audio = [
       soundfile
     ];
+    quantize = [
+      torchao
+    ];
   };
 
   pythonImportsCheck = [ "pocket_tts" ];
