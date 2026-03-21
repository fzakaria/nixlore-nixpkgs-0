From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ilmbase: Repalce meta.insecure with meta.knownVulnerabilities
Date: Sat, 21 Mar 2026 12:18:50 +0000
Message-ID: <501924.patch.db9e17da82c3@nixpkgs.nixlore.dev>
In-Reply-To: <501924@nixpkgs.nixlore.dev>
References: <501924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501924/commits/db9e17da82c3f7d7c1a47c989c36844ab6eac518
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former never did anything to warn users about this package being insecure.

Uses openexr_2's src, so I assume there may be shared vulnerabilities.
---
 pkgs/by-name/il/ilmbase/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/il/ilmbase/package.nix b/pkgs/by-name/il/ilmbase/package.nix
index 465bd610b3a8..82f387fb0ec1 100644
--- a/pkgs/by-name/il/ilmbase/package.nix
+++ b/pkgs/by-name/il/ilmbase/package.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation {
     homepage = "https://www.openexr.com/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
-    insecure = true;
+    inherit (openexr_2.meta) knownVulnerabilities;
   };
 }
