From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] nixos/kime: use sessionVariables for graphic settings
Date: Fri, 05 Dec 2025 19:56:20 +0000
Message-ID: <468214.patch.82437de1cb01@nixpkgs.nixlore.dev>
In-Reply-To: <468214@nixpkgs.nixlore.dev>
References: <468214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468214/commits/82437de1cb01c541e956605df68c0d13434937fb
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/kime.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/kime.nix b/nixos/modules/i18n/input-method/kime.nix
index c579731a965d..8d04623d6e2c 100644
--- a/nixos/modules/i18n/input-method/kime.nix
+++ b/nixos/modules/i18n/input-method/kime.nix
@@ -63,7 +63,7 @@ in
   config = lib.mkIf (imcfg.enable && imcfg.type == "kime") {
     i18n.inputMethod.package = pkgs.kime;
 
-    environment.variables = {
+    environment.sessionVariables = {
       GTK_IM_MODULE = "kime";
       QT_IM_MODULE = "kime";
       XMODIFIERS = "@im=kime";
