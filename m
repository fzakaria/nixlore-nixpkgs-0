From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix: drop the recent patch on darwin, fixing build
Date: Fri, 05 Dec 2025 20:31:49 +0000
Message-ID: <468221.patch.b5041411bdbd@nixpkgs.nixlore.dev>
In-Reply-To: <468221@nixpkgs.nixlore.dev>
References: <468221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468221/commits/b5041411bdbd4366066f05279a98eff996965266
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/316056678
(cherry picked from commit 1dfe8631a754472933759402ddabae724c646108)
---
 pkgs/tools/package-management/nix/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index feaa0ed0cf15..877ab89b4a8e 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -178,13 +178,14 @@ lib.makeExtensible (
             hash = "sha256-NLGXPLjENLeKVOg3OZgHXZ+1x6sPIKq9FHH8pxbCrDI=";
           };
         }).appendPatches
-          [
-            (fetchpatch2 {
+          (
+            # issues on darwin: https://github.com/NixOS/nixpkgs/pull/468208#issuecomment-3626314109
+            lib.optional stdenv.isLinux (fetchpatch2 {
               name = "nix-2.31-14240-sri-error-message.patch";
               url = "https://github.com/NixOS/nix/commit/56751b1cd2c4700c71c545f2246adf602c97fdf5.patch";
               hash = "sha256-CerSBAI+H2RqPp9jsCP0QIM2rZYx3yBZHVVUAztgc18=";
             })
-          ];
+          );
 
       nix_2_31 = addTests "nix_2_31" self.nixComponents_2_31.nix-everything;
 
