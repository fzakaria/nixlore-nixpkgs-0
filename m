From: "Aras14HD" <aras@aras14.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/automx2: add nginx option to make it possible to not use nginx
Date: Mon, 16 Nov 2026 19:16:24 +0000
Message-ID: <589130.patch.88de97950846@nixpkgs.nixlore.dev>
In-Reply-To: <589130@nixpkgs.nixlore.dev>
References: <589130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589130/commits/88de9795084621796f829bc1072dcb8a517a82e9
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/automx2.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index 2cfb5f491341..8ca0326a1eba 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -35,6 +35,12 @@ in
         description = "Port used by automx2.";
       };
 
+      nginx = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to configure nginx hosts";
+      };
+
       settings = lib.mkOption {
         inherit (format) type;
         description = ''
@@ -46,7 +52,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    services.nginx = {
+    services.nginx = lib.mkIf cfg.nginx {
       enable = true;
       virtualHosts = {
         "autoconfig.${cfg.domain}" = {
