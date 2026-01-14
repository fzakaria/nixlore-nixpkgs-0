From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/homebox: set HOME env var to fix startup issue
Date: Wed, 14 Jan 2026 22:17:33 +0000
Message-ID: <480180.patch.cae1c78067d1@nixpkgs.nixlore.dev>
In-Reply-To: <480180@nixpkgs.nixlore.dev>
References: <480180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480180/commits/cae1c78067d10fa4a362ee6afde09caa8c68d624
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch homebox logs this at startup:

  failed to create modcache index dir: mkdir /var/empty/.cache: read-only file system

(cherry picked from commit 55d5a8cb76ee9fa5eca73aea2d9d557388d29582)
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
