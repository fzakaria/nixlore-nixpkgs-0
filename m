From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release/lix: init
Date: Mon, 22 Sep 2025 13:21:36 +0000
Message-ID: <445223.patch.9a28092d32f5@nixpkgs.nixlore.dev>
In-Reply-To: <445223@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223/commits/9a28092d32f522af05c4d5fc534e0e35479cc610
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This initialize a handy Lix closure to test the functioning behavior of
our overlaying mechanism on NixOS.

Change-Id: If3f6dac588a4db31dd069fb9f848926b28f1b58d
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/release.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index 0fcc22981be5..e8baabfc4a5e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -562,5 +562,21 @@ rec {
         services.postgresql.package = pkgs.postgresql;
       }
     );
+
+    lix = makeClosure (
+      { pkgs, ... }:
+      {
+        lix.enable = true;
+        environment.systemPackages = [
+          pkgs.nixpkgs-review
+          pkgs.nix-direnv
+          pkgs.nix-eval-jobs
+          pkgs.nix-fast-build
+          pkgs.colmena
+          pkgs.nix-update
+          pkgs.nix-serve-ng
+        ];
+      }
+    );
   };
 }
