From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.latest.nix-init init
Date: Mon, 01 Dec 2025 21:38:36 +0000
Message-ID: <466954.patch.28a39c78db35@nixpkgs.nixlore.dev>
In-Reply-To: <466954@nixpkgs.nixlore.dev>
References: <466954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466954/commits/28a39c78db35a0d0443b3995fdcd855769cf9588
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also requires a lix override
---
 pkgs/tools/package-management/lix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 3d402d6fd06e..ebf4a6fd6b09 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -23,6 +23,7 @@
   nix-serve-ng,
   colmena,
   nix-update,
+  nix-init,
 
   storeDir ? "/nix/store",
   stateDir ? "/nix/var",
@@ -136,6 +137,10 @@ let
             nix = self.lix;
             inherit (self) nixpkgs-review;
           };
+
+          nix-init = nix-init.override {
+            nix = self.lix;
+          };
         };
     };
 
