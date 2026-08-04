From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.txdbus: modernize
Date: Tue, 04 Aug 2026 16:09:54 +0000
Message-ID: <549196.patch.b7b7bc604059@nixpkgs.nixlore.dev>
In-Reply-To: <549196@nixpkgs.nixlore.dev>
References: <549196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549196/commits/b7b7bc60405992a66d7438e57d88d8d7d776eff4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txdbus/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/txdbus/default.nix b/pkgs/development/python-modules/txdbus/default.nix
index 4f63c373c569..9271bfda2133 100644
--- a/pkgs/development/python-modules/txdbus/default.nix
+++ b/pkgs/development/python-modules/txdbus/default.nix
@@ -7,14 +7,17 @@
   twisted,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "txdbus";
   version = "1.1.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "8375a5fb68a12054f0def91af800c821fb2232949337756ed975f88d8ea2bc97";
+    pname = "txdbus";
+    inherit (finalAttrs) version;
+    hash = "sha256-g3Wl+2ihIFTw3vka+ADIIfsiMpSTN3Vu2XX4jY6ivJc=";
   };
 
   build-system = [ setuptools ];
@@ -32,4 +35,4 @@ buildPythonPackage rec {
     platforms = lib.platforms.linux;
     maintainers = [ ];
   };
-}
+})
