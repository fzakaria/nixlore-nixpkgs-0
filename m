From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixos/hime: use sessionVariables for graphic settings
Date: Fri, 05 Dec 2025 19:56:18 +0000
Message-ID: <468214.patch.b846a7ea14c3@nixpkgs.nixlore.dev>
In-Reply-To: <468214@nixpkgs.nixlore.dev>
References: <468214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468214/commits/b846a7ea14c34d65dc5b98f8571e20724b9c27b9
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/hime.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/hime.nix b/nixos/modules/i18n/input-method/hime.nix
index 40349972bccb..d780bd7b74dd 100644
--- a/nixos/modules/i18n/input-method/hime.nix
+++ b/nixos/modules/i18n/input-method/hime.nix
@@ -10,7 +10,7 @@ in
 {
   config = lib.mkIf (imcfg.enable && imcfg.type == "hime") {
     i18n.inputMethod.package = pkgs.hime;
-    environment.variables = {
+    environment.sessionVariables = {
       GTK_IM_MODULE = "hime";
       QT_IM_MODULE = "hime";
       XMODIFIERS = "@im=hime";
