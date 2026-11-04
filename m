From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.omniorbpy: 4.3.2 -> 4.3.4 + sync version with omniorb
Date: Wed, 04 Nov 2026 14:50:25 +0000
Message-ID: <583204.patch.a86e5c5134ab@nixpkgs.nixlore.dev>
In-Reply-To: <583204@nixpkgs.nixlore.dev>
References: <583204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583204/commits/a86e5c5134abe63e1b56ef6241d9207eb56b0a0a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/omniorbpy/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/omniorbpy/default.nix b/pkgs/development/python-modules/omniorbpy/default.nix
index 5587f6206f34..ae1398e4027e 100644
--- a/pkgs/development/python-modules/omniorbpy/default.nix
+++ b/pkgs/development/python-modules/omniorbpy/default.nix
@@ -7,14 +7,14 @@
   python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "omniorbpy";
-  version = "4.3.2";
+  inherit (omniorb) version;
   pyproject = false;
 
   src = fetchurl {
-    url = "https://downloads.sourceforge.net/omniorb/omniORBpy-${version}.tar.bz2";
-    hash = "sha256-y1cX1BKhAbr0MPWYysfWkjGITa5DctjirfPd7rxffrs=";
+    url = "https://downloads.sourceforge.net/omniorb/omniORBpy-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-pwnDx3ucawhhbhyeEqWpudXMwfLc9vZH8gUBjXf4Gac=";
   };
 
   outputs = [
@@ -55,4 +55,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ nim65s ];
     platforms = lib.platforms.unix;
   };
-}
+})
