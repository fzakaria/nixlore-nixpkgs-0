From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] replace: correctly set outputs
Date: Wed, 09 Dec 2026 20:18:41 +0000
Message-ID: <600007.patch.241b2ed2f712@nixpkgs.nixlore.dev>
In-Reply-To: <600007@nixpkgs.nixlore.dev>
References: <600007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600007/commits/241b2ed2f712656d39ddee80df0671a2b60ccb69
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package only builds a single output.  Don't try to claim otherwise.
---
 pkgs/by-name/re/replace/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/re/replace/package.nix b/pkgs/by-name/re/replace/package.nix
index b6a02ce0facc..058e2c6e66ac 100644
--- a/pkgs/by-name/re/replace/package.nix
+++ b/pkgs/by-name/re/replace/package.nix
@@ -13,11 +13,6 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "18hkwhaz25s6209n5mpx9hmkyznlzygqj488p2l7nvp9zrlxb9sf";
   };
 
-  outputs = [
-    "out"
-    "man"
-  ];
-
   makeFlags = [
     "TREE=$(out)"
     "MANTREE=$(TREE)/share/man"
