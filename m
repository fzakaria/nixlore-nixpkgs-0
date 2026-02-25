From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.b2sdk: 2.10.2 -> 2.10.3
Date: Wed, 25 Feb 2026 22:07:39 +0000
Message-ID: <494165.patch.ffbfb58cc36f@nixpkgs.nixlore.dev>
In-Reply-To: <494165@nixpkgs.nixlore.dev>
References: <494165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494165/commits/ffbfb58cc36f4a70592584d5974aadd6355bfcf3
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/b2sdk/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
index ba6469bfdc56..74bb155da240 100644
--- a/pkgs/development/python-modules/b2sdk/default.nix
+++ b/pkgs/development/python-modules/b2sdk/default.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   logfury,
   annotated-types,
-  packaging,
-  pdm-backend,
+  hatchling,
+  hatch-vcs,
   pytest-lazy-fixtures,
   pytest-mock,
   pytest-timeout,
@@ -14,27 +14,30 @@
   pythonOlder,
   requests,
   responses,
+  tenacity,
   tqdm,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "b2sdk";
-  version = "2.10.2";
+  version = "2.10.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Backblaze";
     repo = "b2-sdk-python";
     tag = "v${version}";
-    hash = "sha256-RWHD1ARPSKHmGKY0xdCBn3Qj4GxAfn4o8eacMQ5RT1k=";
+    hash = "sha256-Gu4MRfjNWuwEFn13U49dEndWA/HNPwrQdX9VEz1ny+M=";
   };
 
-  build-system = [ pdm-backend ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
   dependencies = [
     annotated-types
-    packaging
     logfury
     requests
   ]
@@ -46,6 +49,7 @@ buildPythonPackage rec {
     pytest-timeout
     pytestCheckHook
     responses
+    tenacity
     tqdm
   ];
 
