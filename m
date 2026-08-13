From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nextcloud: add maintenance_window_start setting
Date: Thu, 13 Aug 2026 20:57:10 +0000
Message-ID: <552421.patch.3c4b5f81d0ad@nixpkgs.nixlore.dev>
In-Reply-To: <552421@nixpkgs.nixlore.dev>
References: <552421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552421/commits/3c4b5f81d0ad5ff3a70bf3cfb23f5284a9948a8a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 6c9f061b1697..c235e8f0e2bb 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -970,6 +970,17 @@ in
               the `+49` prefix can be omitted for phone numbers.
             '';
           };
+          maintenance_window_start = lib.mkOption {
+            default = 100;
+            type = lib.types.int;
+            example = 1;
+            description = ''
+              UTC Hour for maintenance windows which advertise themselves as not time sensitive.
+              A value of 1, e.g., will only run these background jobs between 01:00am UTC and
+              05:00am UTC.
+              Default is 100 which disables this feature.
+            '';
+          };
           "profile.enabled" = lib.mkEnableOption "global profiles" // {
             description = ''
               Makes user-profiles globally available under `nextcloud.tld/u/user.name`.
