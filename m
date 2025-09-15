From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix: add nix-update
Date: Mon, 15 Sep 2025 18:24:33 +0000
Message-ID: <443236.patch.76789bd9f031@nixpkgs.nixlore.dev>
In-Reply-To: <443236@nixpkgs.nixlore.dev>
References: <443236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443236/commits/76789bd9f031d8a4a1f85a08db4b3c73ebe771b8
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update references nix and nixpkgs-review so we need to override it.
---
 pkgs/tools/package-management/lix/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 10ddbc22d2fc..735ab706eb9e 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -22,6 +22,7 @@
   haskell,
   nix-serve-ng,
   colmena,
+  nix-update,
 
   storeDir ? "/nix/store",
   stateDir ? "/nix/var",
@@ -127,6 +128,11 @@ let
             nix = self.lix;
             inherit (self) nix-eval-jobs;
           };
+
+          nix-update = nix-update.override {
+            nix = self.lix;
+            inherit (self) nixpkgs-review;
+          };
         };
     };
 
