From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/91] python3Packages.upb-lib: 0.6.1 -> 0.7.2
Date: Wed, 03 Jun 2026 02:53:41 +0000
Message-ID: <527384.patch.b9ab8c9d32d9@nixpkgs.nixlore.dev>
In-Reply-To: <527384@nixpkgs.nixlore.dev>
References: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384/commits/b9ab8c9d32d9b45a37bede547253ced552ee286f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gwww/upb-lib/releases/tag/0.7.0
https://github.com/gwww/upb-lib/releases/tag/0.7.1
https://github.com/gwww/upb-lib/releases/tag/0.7.2
---
 .../python-modules/upb-lib/default.nix           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/upb-lib/default.nix b/pkgs/development/python-modules/upb-lib/default.nix
index 49755902d145..aa7de4d10ca3 100644
--- a/pkgs/development/python-modules/upb-lib/default.nix
+++ b/pkgs/development/python-modules/upb-lib/default.nix
@@ -3,28 +3,28 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  pyserial-asyncio-fast,
   pytestCheckHook,
   pytz,
+  serialx,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "upb-lib";
-  version = "0.6.1";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gwww";
     repo = "upb-lib";
-    tag = version;
-    hash = "sha256-tjmsg8t2/WEjnRHyqN2lxsAgfISV1uAnhmq2dXAG15A=";
+    tag = finalAttrs.version;
+    hash = "sha256-J7jE/r+NkuzZxI4EnECH0HSnje2RqkZanEL8L5rUP1k=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
-    pyserial-asyncio-fast
     pytz
+    serialx
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -34,8 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library for interacting with UPB PIM";
     homepage = "https://github.com/gwww/upb-lib";
-    changelog = "https://github.com/gwww/upb-lib/releases/tag/${src.tag}";
+    changelog = "https://github.com/gwww/upb-lib/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
