From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-piper: 2.3.1 -> 2.4.2
Date: Sun, 23 Aug 2026 17:28:08 +0000
Message-ID: <555806.patch.1cb79dc03ef6@nixpkgs.nixlore.dev>
In-Reply-To: <555806@nixpkgs.nixlore.dev>
References: <555806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555806/commits/1cb79dc03ef678024a5726500b77f5574c24b348
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wy/wyoming-piper/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
index 9932b79dbbf8..6a77bcb0bbed 100644
--- a/pkgs/by-name/wy/wyoming-piper/package.nix
+++ b/pkgs/by-name/wy/wyoming-piper/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wyoming-piper";
-  version = "2.3.1";
+  version = "2.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "wyoming-piper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LKt1BNa9jrZIDUZxZvniZcPrAuUkwOs85uIiA5mFWyY=";
+    hash = "sha256-5jYV2DZcUe6RzigRMId8DybvhRnOhHcwN32aVKgEZDo=";
   };
 
   build-system = with python3Packages; [
@@ -37,22 +37,27 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ]
     ++ wyoming.optional-dependencies.zeroconf;
 
+  optional-dependencies = with python3Packages; {
+    http = wyoming.optional-dependencies.http;
+    # We do not follow the dependency dance upstream does as that would require overrideAttrs.
+    # omnivoice = [ omnivoice ]; # not packaged, yet
+    web = [ flask ];
+    zeroconf = wyoming.optional-dependencies.zeroconf;
+    zh = piper-tts.optional-dependencies.zh;
+  };
+
   pythonImportsCheck = [
     "wyoming_piper"
   ];
 
-  doCheck = false; # only test requires network
-
   nativeCheckInputs = with python3Packages; [
-    numpy
     pytest-asyncio
     pytestCheckHook
-    python-speech-features
   ];
 
-  disabledTests = [
-    # network access
-    "test_piper"
+  disabledTestPaths = [
+    # requires network access
+    "tests/test_piper.py"
   ];
 
   meta = {
