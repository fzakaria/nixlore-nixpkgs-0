From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] nixos/homebox: set TMPDIR to fix uploading attachments/images
Date: Mon, 12 Jan 2026 14:28:54 +0000
Message-ID: <479367.patch.e5b60d8dc6f2@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/e5b60d8dc6f29b8db6620e024d38cf20a8ac6173
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or else we get this error:

  [...] rename /tmp/ced4804c80b1ed1f6e88060f6d829db421e6dbf3a189715265900b5d6b0243ed.1889b3d16ab36e22.tmp /var/lib/homebox/data/5f42f81b-e9ad-4495-b6a6-9e9f704db30e/documents/ced4804c80b1ed1f6e88060f6d829db421e6dbf3a189715265900b5d6b0243ed: invalid cross-device link" [...]

(The alternative is to disable many systemd hardening directives...)
---
 nixos/modules/services/web-apps/homebox.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
index e52ade290d06..570f2ee2a8ba 100644
--- a/nixos/modules/services/web-apps/homebox.nix
+++ b/nixos/modules/services/web-apps/homebox.nix
@@ -44,6 +44,7 @@ in
           HBOX_OPTIONS_CHECK_GITHUB_RELEASE = "false";
           HBOX_MODE = "production";
           HOME = "/var/lib/homebox";
+          TMPDIR = "/var/lib/homebox/tmp";
         }
       '';
       description = ''
@@ -96,6 +97,9 @@ in
         # Fix this startup issue:
         #   failed to create modcache index dir: mkdir /var/empty/.cache: read-only file system
         HOME = "/var/lib/homebox";
+        # Fix uploading/saving attachments/images:
+        # [...] rename /tmp/ced4804c80b1ed1f6e88060f6d829db421e6dbf3a189715265900b5d6b0243ed.1889b3d16ab36e22.tmp /var/lib/homebox/data/5f42f81b-e9ad-4495-b6a6-9e9f704db30e/documents/ced4804c80b1ed1f6e88060f6d829db421e6dbf3a189715265900b5d6b0243ed: invalid cross-device link" [...]
+        TMPDIR = "/var/lib/homebox/tmp";
       })
 
       (mkIf cfg.database.createLocally {
@@ -121,6 +125,10 @@ in
       requires = lib.optional cfg.database.createLocally "postgresql.target";
       after = lib.optional cfg.database.createLocally "postgresql.target";
       environment = lib.filterAttrs (_: v: v != null) cfg.settings;
+      preStart = ''
+        "${pkgs.coreutils}/bin/rm" -rf /var/lib/homebox/tmp
+        "${pkgs.coreutils}/bin/mkdir" -p /var/lib/homebox/tmp
+      '';
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
