From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.rq: 2.6.1 -> 2.7
Date: Mon, 02 Mar 2026 13:59:28 +0000
Message-ID: <495843.patch.5d1c59468b4f@nixpkgs.nixlore.dev>
In-Reply-To: <495843@nixpkgs.nixlore.dev>
References: <495843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495843/commits/5d1c59468b4f5a080850247379b0d844f02509e4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rq/rq/releases/tag/v2.7
---
 pkgs/development/python-modules/rq/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index 907ccdf3fd0d..246d508816a8 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -20,16 +20,16 @@
   versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rq";
-  version = "2.6.1";
+  version = "2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rq";
     repo = "rq";
-    tag = "v${version}";
-    hash = "sha256-4+zP3pOiZ+r/dt9F2NyxgJsyGPIHgj9XokuPxlWyS1g=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-332K+n3mWf+k7/QvIFJFhuDXqd1t2p8ZVv/l+Y167Bk=";
   };
 
   build-system = [ hatchling ];
@@ -68,8 +68,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library for creating background jobs and processing them";
     homepage = "https://github.com/nvie/rq/";
-    changelog = "https://github.com/rq/rq/releases/tag/${src.tag}";
+    changelog = "https://github.com/rq/rq/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ mrmebelman ];
   };
-}
+})
