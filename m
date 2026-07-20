From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.extras: use finalAttrs
Date: Mon, 20 Jul 2026 23:13:56 +0000
Message-ID: <544006.patch.40a34c7ed42d@nixpkgs.nixlore.dev>
In-Reply-To: <544006@nixpkgs.nixlore.dev>
References: <544006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544006/commits/40a34c7ed42de1975f5ef48923031041f6407ff6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/extras/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/extras/default.nix b/pkgs/development/python-modules/extras/default.nix
index 42693161bad6..eea0fcc57049 100644
--- a/pkgs/development/python-modules/extras/default.nix
+++ b/pkgs/development/python-modules/extras/default.nix
@@ -5,14 +5,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "extras";
   version = "1.0.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "132e36de10b9c91d5d4cc620160a476e0468a88f16c9431817a6729611a81b4e";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Ey423hC5yR1dTMYgFgpHbgRoqI8WyUMYF6ZylhGoG04=";
   };
 
   build-system = [ setuptools ];
@@ -25,4 +25,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/testing-cabal/extras";
     license = lib.licenses.mit;
   };
-}
+})
