From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pgadmin: Use lib.mkEnableOption where possible
Date: Tue, 07 Oct 2025 14:03:50 +0000
Message-ID: <449513.patch.cc38ed457751@nixpkgs.nixlore.dev>
In-Reply-To: <449513@nixpkgs.nixlore.dev>
References: <449513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449513/commits/cc38ed4577517666fd52b6d832b638702d1b1f89
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/admin/pgadmin.nix | 20 +++-----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
index 0fbc6a19a814..1e46d2794261 100644
--- a/nixos/modules/services/admin/pgadmin.nix
+++ b/nixos/modules/services/admin/pgadmin.nix
@@ -94,13 +94,7 @@ in
     };
 
     emailServer = {
-      enable = lib.mkOption {
-        description = ''
-          Enable SMTP email server. This is necessary, if you want to use password recovery or change your own password
-        '';
-        type = lib.types.bool;
-        default = false;
-      };
+      enable = lib.mkEnableOption "SMTP email server. This is necessary, if you want to use password recovery or change your own password";
       address = lib.mkOption {
         description = "SMTP server for email delivery";
         type = lib.types.str;
@@ -111,16 +105,8 @@ in
         type = lib.types.port;
         default = 25;
       };
-      useSSL = lib.mkOption {
-        description = "SMTP server should use SSL";
-        type = lib.types.bool;
-        default = false;
-      };
-      useTLS = lib.mkOption {
-        description = "SMTP server should use TLS";
-        type = lib.types.bool;
-        default = false;
-      };
+      useSSL = lib.mkEnableOption "SSL for connecting to the SMTP server";
+      useTLS = lib.mkEnableOption "TLS for connecting to the SMTP server";
       username = lib.mkOption {
         description = "SMTP server username for email delivery";
         type = lib.types.nullOr lib.types.str;
