From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/homebox: set HOME env var to fix startup issue
Date: Sun, 11 Jan 2026 13:06:22 +0000
Message-ID: <479022.patch.55d5a8cb76ee@nixpkgs.nixlore.dev>
In-Reply-To: <479022@nixpkgs.nixlore.dev>
References: <479022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479022/commits/55d5a8cb76ee9fa5eca73aea2d9d557388d29582
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch homebox logs this at startup:

  failed to create modcache index dir: mkdir /var/empty/.cache: read-only file system
---
 nixos/modules/services/web-apps/homebox.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
index 2fdb1df7cfd1..e52ade290d06 100644
--- a/nixos/modules/services/web-apps/homebox.nix
+++ b/nixos/modules/services/web-apps/homebox.nix
@@ -43,6 +43,7 @@ in
           HBOX_OPTIONS_ALLOW_REGISTRATION = "false";
           HBOX_OPTIONS_CHECK_GITHUB_RELEASE = "false";
           HBOX_MODE = "production";
+          HOME = "/var/lib/homebox";
         }
       '';
       description = ''
@@ -92,6 +93,9 @@ in
         HBOX_OPTIONS_ALLOW_REGISTRATION = "false";
         HBOX_OPTIONS_CHECK_GITHUB_RELEASE = "false";
         HBOX_MODE = "production";
+        # Fix this startup issue:
+        #   failed to create modcache index dir: mkdir /var/empty/.cache: read-only file system
+        HOME = "/var/lib/homebox";
       })
 
       (mkIf cfg.database.createLocally {
