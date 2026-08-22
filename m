From: "Rvfg" <i@rvf6.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/miniflux: allow ADMIN_PASSWORD_FILE in CREATE_ADMIN assertion
Date: Sat, 22 Aug 2026 12:09:26 +0000
Message-ID: <555375.patch.c51f96dfbcc7@nixpkgs.nixlore.dev>
In-Reply-To: <555375@nixpkgs.nixlore.dev>
References: <555375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555375/commits/c51f96dfbcc7f59bd45bf65d56aaa2ac056cf81b
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/miniflux.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index 585f00b9891e..9148419265ef 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -108,8 +108,11 @@ in
   config = mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.config.CREATE_ADMIN == 0 || cfg.adminCredentialsFile != null;
-        message = "services.miniflux.adminCredentialsFile must be set if services.miniflux.config.CREATE_ADMIN is 1";
+        assertion =
+          cfg.config.CREATE_ADMIN == 0
+          || cfg.adminCredentialsFile != null
+          || cfg.config ? ADMIN_PASSWORD_FILE;
+        message = "services.miniflux.adminCredentialsFile or services.miniflux.config.ADMIN_PASSWORD_FILE must be set if services.miniflux.config.CREATE_ADMIN is 1";
       }
     ];
 
