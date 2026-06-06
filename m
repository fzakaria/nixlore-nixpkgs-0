From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.bech32: modernize
Date: Sat, 06 Jun 2026 08:45:45 +0000
Message-ID: <528720.patch.32d41f5d6300@nixpkgs.nixlore.dev>
In-Reply-To: <528720@nixpkgs.nixlore.dev>
References: <528720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528720/commits/32d41f5d6300641e594655d5388eaa2ac80368ca
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bech32/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bech32/default.nix b/pkgs/development/python-modules/bech32/default.nix
index 5ada5e1862b5..dbe73744fc39 100644
--- a/pkgs/development/python-modules/bech32/default.nix
+++ b/pkgs/development/python-modules/bech32/default.nix
@@ -4,20 +4,24 @@
   fetchPypi,
   setuptools,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bech32";
   version = "1.2.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-fW24IUYDvXhx/PpsCCbvaLhbCr2Q+iHChanF4h0r2Jk=";
   };
 
   build-system = [ setuptools ];
 
+  pythonImportsCheck = [ "bech32" ];
+
   meta = {
     homepage = "https://pypi.org/project/bech32/";
     license = with lib.licenses; [ mit ];
   };
-}
+})
