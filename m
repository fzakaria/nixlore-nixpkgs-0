From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.browserforge: 1.2.3 -> 1.2.4
Date: Tue, 03 Feb 2026 22:36:44 +0000
Message-ID: <486725.patch.bf0ef18a2fbb@nixpkgs.nixlore.dev>
In-Reply-To: <486725@nixpkgs.nixlore.dev>
References: <486725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486725/commits/bf0ef18a2fbb9ecd42dad412a24abd5ed92a2662
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/browserforge/default.nix       | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/browserforge/default.nix b/pkgs/development/python-modules/browserforge/default.nix
index 3afbfa6f88f4..4958004ba5a6 100644
--- a/pkgs/development/python-modules/browserforge/default.nix
+++ b/pkgs/development/python-modules/browserforge/default.nix
@@ -1,34 +1,33 @@
 {
   lib,
   aiofiles,
+  apify-fingerprint-datapoints,
   buildPythonPackage,
   click,
   fetchFromGitHub,
   httpx,
   orjson,
   poetry-core,
-  pythonOlder,
   rich,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "browserforge";
-  version = "1.2.3";
+  version = "1.2.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "daijro";
     repo = "browserforge";
-    tag = "v${version}";
-    hash = "sha256-D5GlUZ4KT6kqPQVcpli8T++xoXl1YUVGZu8rePJQ44A=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8mh1Wok96rwUNAdnaoI1VYkyNr50JX/K7o04n/epuMo=";
   };
 
   build-system = [ poetry-core ];
 
   dependencies = [
     aiofiles
+    apify-fingerprint-datapoints
     click
     httpx
     orjson
@@ -46,4 +45,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
