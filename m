From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/uim: use sessionVariables for graphic settings
Date: Fri, 05 Dec 2025 19:56:22 +0000
Message-ID: <468214.patch.0ae7f948b6f7@nixpkgs.nixlore.dev>
In-Reply-To: <468214@nixpkgs.nixlore.dev>
References: <468214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468214/commits/0ae7f948b6f7c6171cb64dc7cc7259ac1e2de95b
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/uim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/uim.nix b/nixos/modules/i18n/input-method/uim.nix
index 2f40a94da6a1..00467ad6539c 100644
--- a/nixos/modules/i18n/input-method/uim.nix
+++ b/nixos/modules/i18n/input-method/uim.nix
@@ -33,7 +33,7 @@ in
   config = lib.mkIf (imcfg.enable && imcfg.type == "uim") {
     i18n.inputMethod.package = pkgs.uim;
 
-    environment.variables = {
+    environment.sessionVariables = {
       GTK_IM_MODULE = "uim";
       QT_IM_MODULE = "uim";
       XMODIFIERS = "@im=uim";
