From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets: add nixos-rebuild-ng
Date: Sat, 04 Apr 2026 15:13:45 +0000
Message-ID: <506655.patch.7128d7f1b9e5@nixpkgs.nixlore.dev>
In-Reply-To: <506655@nixpkgs.nixlore.dev>
References: <506655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506655/commits/7128d7f1b9e5fbeb2bc3ab982583a26e5ed51481
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 8ebcd187f4a3..615281fc99ff 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -23,6 +23,7 @@
   nix-fast-build,
   haskell,
   nix-serve-ng,
+  nixos-rebuild-ng,
   colmena,
   nix-update,
   nix-init,
@@ -143,6 +144,10 @@ let
             }))
           ];
 
+          nixos-rebuild-ng = nixos-rebuild-ng.override {
+            nix = self.lix;
+          };
+
           colmena = colmena.override {
             nix = self.lix;
             inherit (self) nix-eval-jobs;
