From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.bech32: migrate to pyproject
Date: Sat, 06 Jun 2026 08:45:44 +0000
Message-ID: <528720.patch.f2bc7d7124a3@nixpkgs.nixlore.dev>
In-Reply-To: <528720@nixpkgs.nixlore.dev>
References: <528720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528720/commits/f2bc7d7124a329730b89ba2dff70aa147d737270
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bech32/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bech32/default.nix b/pkgs/development/python-modules/bech32/default.nix
index 7cc784c54410..5ada5e1862b5 100644
--- a/pkgs/development/python-modules/bech32/default.nix
+++ b/pkgs/development/python-modules/bech32/default.nix
@@ -2,17 +2,20 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 buildPythonPackage rec {
   pname = "bech32";
   version = "1.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-fW24IUYDvXhx/PpsCCbvaLhbCr2Q+iHChanF4h0r2Jk=";
   };
 
+  build-system = [ setuptools ];
+
   meta = {
     homepage = "https://pypi.org/project/bech32/";
     license = with lib.licenses; [ mit ];
