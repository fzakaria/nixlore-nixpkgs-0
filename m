From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythpn3Packages.rctclient: migrate to finalAttrs
Date: Sun, 26 Apr 2026 17:44:16 +0000
Message-ID: <513749.patch.9c99b0985e0c@nixpkgs.nixlore.dev>
In-Reply-To: <513749@nixpkgs.nixlore.dev>
References: <513749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513749/commits/9c99b0985e0c54831fcd95e361e9bf0d970031ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rctclient/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/rctclient/default.nix b/pkgs/development/python-modules/rctclient/default.nix
index effc8f73d0fb..488ad68e7c1b 100644
--- a/pkgs/development/python-modules/rctclient/default.nix
+++ b/pkgs/development/python-modules/rctclient/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rctclient";
   version = "0.0.5";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "svalouch";
     repo = "python-rctclient";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-f85ETzuZpOgnWpiLipLtAjOPn63yniCffWdPLyCEC3w=";
   };
 
@@ -30,8 +30,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python implementation of the RCT Power GmbH Serial Communication Protocol";
     homepage = "https://github.com/svalouch/python-rctclient";
-    changelog = "https://github.com/svalouch/python-rctclient/releases/tag/${src.tag}";
-    license = with lib.licenses; [ gpl3Only ];
+    changelog = "https://github.com/svalouch/python-rctclient/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ _9R ];
   };
-}
+})
