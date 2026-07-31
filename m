From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.groestlcoin-hash: modernize
Date: Fri, 31 Jul 2026 14:14:48 +0000
Message-ID: <547768.patch.25656058b677@nixpkgs.nixlore.dev>
In-Reply-To: <547768@nixpkgs.nixlore.dev>
References: <547768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547768/commits/25656058b6775a339d9a5142bd8d79710ff6a5c5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/groestlcoin-hash/default.nix        | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/groestlcoin-hash/default.nix b/pkgs/development/python-modules/groestlcoin-hash/default.nix
index 2d386c6f7c6d..202e84599c9d 100644
--- a/pkgs/development/python-modules/groestlcoin-hash/default.nix
+++ b/pkgs/development/python-modules/groestlcoin-hash/default.nix
@@ -5,15 +5,17 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "groestlcoin-hash";
   version = "1.0.3";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "groestlcoin_hash";
-    inherit version;
-    sha256 = "31a8f6fa4c19db5258c3c73c071b71702102c815ba862b6015d9e4b75ece231e";
+    inherit (finalAttrs) version;
+    hash = "sha256-Maj2+kwZ21JYw8c8BxtxcCECyBW6hitgFdnkt17OIx4=";
   };
 
   build-system = [ setuptools ];
@@ -26,4 +28,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ gruve-p ];
     license = lib.licenses.mit;
   };
-}
+})
