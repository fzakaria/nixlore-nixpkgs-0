From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] nixos/homebox: set HOME env var to fix startup issue
Date: Mon, 12 Jan 2026 14:28:53 +0000
Message-ID: <479367.patch.f472525259cb@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/f472525259cba6a4a2abbee934eb25e48fa966e6
X-GitHub-Login: pblgomez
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
