From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] haproxy: 3.3.11 -> 3.3.17
Date: Thu, 29 Oct 2026 01:01:26 +0000
Message-ID: <580329.patch.6e17f7ac46ce@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/6e17f7ac46cecd5b18b85448ea5e33cfaf2740b3
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: unstable has moved to haproxy 3.4
---
 pkgs/by-name/ha/haproxy/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index aeba1f57889e..2d1bd53097da 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -34,22 +34,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "haproxy";
-  version = "3.3.11";
+  version = "3.3.17";
 
   src = fetchurl {
     url = "https://www.haproxy.org/download/${lib.versions.majorMinor finalAttrs.version}/src/haproxy-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ywGFCNBymseyaGlEqKk37a3bB0ThDNEFfdZQFQzcKD4=";
+    hash = "sha256-zyIeGOHS2BVcQEhbQ4mvTHvN/HdNgG3POR+dJH5MG2M=";
   };
 
-  patches = [
-    # Remove once the packaged release fixes CVE-2026-90678.
-    (fetchpatch {
-      name = "CVE-2026-90678.patch";
-      url = "https://github.com/haproxy/haproxy/commit/81482d95aa6dfbd3f6eadd2f3650f256dc0b4e03.patch";
-      hash = "sha256-jmupw5lPzWqutD4RpAECetFNLzXvejWS4PCoMW+ZPtM=";
-    })
-  ];
-
   buildInputs = [
     sslPkg
     zlib
