From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librandombytes: update meta.license
Date: Wed, 05 Aug 2026 11:06:33 +0000
Message-ID: <549492.patch.d6aafc74afbd@nixpkgs.nixlore.dev>
In-Reply-To: <549492@nixpkgs.nixlore.dev>
References: <549492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549492/commits/d6aafc74afbdcdc58698b3bc8b2f44cc88aaeb44
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add OR operator, as per https://randombytes.cr.yp.to/license.html
- Update URL to license in comment
(the previous URL is included in the page the replaced one points to).

Ref: https://github.com/ngi-nix/projects/issues/102

This work is done as part of Summer of Nix 2026.
---
 pkgs/by-name/li/librandombytes/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
index 9850c011d244..ee84de3b8585 100644
--- a/pkgs/by-name/li/librandombytes/package.nix
+++ b/pkgs/by-name/li/librandombytes/package.nix
@@ -57,14 +57,15 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://randombytes.cr.yp.to/";
     description = "Simple API for applications generating fresh randomness";
     changelog = "https://randombytes.cr.yp.to/download.html";
-    license = with lib.licenses; [
-      # Upstream specifies the public domain licenses with the terms here https://cr.yp.to/spdx.html
-      publicDomain
-      cc0
-      bsd0
-      mit
-      mit0
-    ];
+    license =
+      # Upstream specifies the public domain licenses with the terms here https://randombytes.cr.yp.to/license.html
+      lib.licenses.OR [
+        lib.licenses.publicDomain
+        lib.licenses.cc0
+        lib.licenses.bsd0
+        lib.licenses.mit
+        lib.licenses.mit0
+      ];
     maintainers = with lib.maintainers; [
       kiike
       imadnyc
