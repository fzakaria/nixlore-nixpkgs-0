From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/modules/opencloud: make package for webPackage and idpWebPackage follow refactor
Date: Fri, 21 Aug 2026 10:22:35 +0000
Message-ID: <555011.patch.b836c03e5a67@nixpkgs.nixlore.dev>
In-Reply-To: <555011@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011/commits/b836c03e5a6797bd312539d9e917f5d5095d92f5
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/opencloud.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
index ae6609766704..d2789d0fedbb 100644
--- a/nixos/modules/services/web-apps/opencloud.nix
+++ b/nixos/modules/services/web-apps/opencloud.nix
@@ -28,8 +28,18 @@ in
           Use `pkgs.opencloud-production` package for the production release.
         '';
       };
-      webPackage = lib.mkPackageOption pkgs [ "opencloud" "web" ] { };
-      idpWebPackage = lib.mkPackageOption pkgs [ "opencloud" "idp-web" ] { };
+      webPackage = lib.mkOption {
+        type = lib.types.package;
+        default = config.services.opencloud.package.web;
+        defaultText = "config.services.opencloud.package.web";
+        description = "The web package to use.";
+      };
+      idpWebPackage = lib.mkOption {
+        type = lib.types.package;
+        default = config.services.opencloud.package.idp-web;
+        defaultText = "config.services.opencloud.package.idp-web";
+        description = "The idp-web package to use.";
+      };
 
       user = lib.mkOption {
         type = types.str;
