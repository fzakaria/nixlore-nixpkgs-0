From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] terraform-providers.charpand_openprovider: switch back to buildGoModule
Date: Mon, 02 Nov 2026 06:01:30 +0000
Message-ID: <582099.patch.00f0993d5080@nixpkgs.nixlore.dev>
In-Reply-To: <582099@nixpkgs.nixlore.dev>
References: <582099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582099/commits/00f0993d50808253858859ee70444c7d1e6e8931
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.27 is now the default
---
 .../networking/cluster/terraform-providers/default.nix      | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index e4b6ab0d1e09..e5255a4ff3a1 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildGoModule,
-  buildGoLatestModule,
   fetchFromGitHub,
   fetchFromGitLab,
   callPackage,
@@ -118,11 +117,6 @@ let
             CGO_ENABLED = "1";
           };
         });
-    # From version 1.0.2, `go.mod` requires Go 1.27 (version 1.1.2 requires Go 1.27.1).
-    # Remove this override when `buildGoModule` uses Go 1.27.1 or newer.
-    charpand_openprovider = automated-providers.charpand_openprovider.override {
-      mkProviderGoModule = buildGoLatestModule;
-    };
     # The `main` package of the provider is not at the root of the repository.
     # The repository also has a CLI, which is not built here.
     tasansga_lldap = automated-providers.tasansga_lldap.overrideAttrs (_: {
