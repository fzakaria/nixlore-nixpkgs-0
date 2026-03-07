From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/librechat: set config version by default
Date: Sat, 07 Mar 2026 20:36:48 +0000
Message-ID: <497688.patch.d0200948ee45@nixpkgs.nixlore.dev>
In-Reply-To: <497688@nixpkgs.nixlore.dev>
References: <497688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497688/commits/d0200948ee45b59d5bcb4fbd77c3996f58ea31cd
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like after upgrading from 0.8.0 to 0.8.2 this is mandatory.
---
 nixos/modules/services/web-apps/librechat.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
index 7313779305d8..932f81404af3 100644
--- a/nixos/modules/services/web-apps/librechat.nix
+++ b/nixos/modules/services/web-apps/librechat.nix
@@ -129,9 +129,11 @@ in
       type = lib.types.submodule {
         freeformType = format.type;
       };
-      default = { };
+      default = {
+        version = "1.2.1";
+      };
       example = {
-        version = "1.0.8";
+        version = "1.2.1";
         cache = true;
         interface = {
           privacyPolicy = {
