From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mesa.disallowedRequisites: avoid `null` values
Date: Sat, 19 Jul 2025 09:44:30 +0000
Message-ID: <426620.patch.879f518a630e@nixpkgs.nixlore.dev>
In-Reply-To: <426620@nixpkgs.nixlore.dev>
References: <426620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426620/commits/879f518a630e93449007039ea1604eb6cd837580
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See e.g. 40df6d5

(cherry picked from commit 0170f90d6c3e56b98289f8956d1add375fcfb423)
---
 pkgs/development/libraries/mesa/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index f691f2d3bf8c..ef7eaea5f418 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -341,9 +341,9 @@ stdenv.mkDerivation {
       (buildPackages.mesa.cross_tools or null)
     ];
 
-  disallowedRequisites = lib.optionals needNativeCLC [
-    (buildPackages.mesa.cross_tools or null)
-  ];
+  disallowedRequisites = lib.optional (
+    needNativeCLC && buildPackages.mesa ? cross_tools
+  ) buildPackages.mesa.cross_tools;
 
   doCheck = false;
 
