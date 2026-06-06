From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bandcamp-api: modernize
Date: Sat, 06 Jun 2026 03:08:29 +0000
Message-ID: <528646.patch.86bd2620b591@nixpkgs.nixlore.dev>
In-Reply-To: <528646@nixpkgs.nixlore.dev>
References: <528646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528646/commits/86bd2620b59127dee46c0be41dedcd1bd5794c49
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bandcamp-api/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bandcamp-api/default.nix b/pkgs/development/python-modules/bandcamp-api/default.nix
index f0c0140bd68a..a1fbaaffc8bb 100644
--- a/pkgs/development/python-modules/bandcamp-api/default.nix
+++ b/pkgs/development/python-modules/bandcamp-api/default.nix
@@ -10,15 +10,16 @@
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bandcamp-api";
   version = "0.2.3";
-
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "bandcamp_api";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-7/WXMo7fCDMHATp4hEB8b7fNJWisUv06hbP+O878Phs=";
   };
 
@@ -43,4 +44,4 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
