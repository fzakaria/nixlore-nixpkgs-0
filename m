From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] redo: clarify licenses
Date: Thu, 04 Jun 2026 10:18:19 +0000
Message-ID: <527910.patch.6dff14e979f7@nixpkgs.nixlore.dev>
In-Reply-To: <527910@nixpkgs.nixlore.dev>
References: <527910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527910/commits/6dff14e979f7a09c035350c533e23579a7d3f53e
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The author accepts either BSD-2-Clause, MIT, or ISC
---
 pkgs/by-name/re/redo/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redo/package.nix b/pkgs/by-name/re/redo/package.nix
index cd523ef086cf..2eeff75e1963 100644
--- a/pkgs/by-name/re/redo/package.nix
+++ b/pkgs/by-name/re/redo/package.nix
@@ -35,7 +35,14 @@ stdenv.mkDerivation {
   meta = {
     homepage = "https://github.com/jdebp/redo";
     description = "System for building target files from source files";
-    license = lib.licenses.bsd2;
+    # https://github.com/jdebp/redo/blob/trunk/source/COPYING
+    license =
+      with lib.licenses;
+      OR [
+        bsd2 # for some reason BSD-2-Clause and FreeBSD, despite being synonyms, are listed separately
+        isc
+        mit
+      ];
     maintainers = [ ];
     mainProgram = "redo";
     platforms = lib.platforms.unix;
