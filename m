From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: improve error log settings
Date: Sun, 01 Nov 2026 21:32:18 +0000
Message-ID: <581946.patch.117d7ebc589c@nixpkgs.nixlore.dev>
In-Reply-To: <581946@nixpkgs.nixlore.dev>
References: <581946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581946/commits/117d7ebc589cceea5a2385265bd6aa8e6752f847
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `catch_workers_output` isn't a php.ini setting. While it could be set
  for phpfpm itself, using this seems broken as described in #581292.

* Set `error_log` in `php.ini` to `syslog` to work around the issue. The
  effect is that stuff logged via `error_log` in PHP (including
  classical PHP errors) ends up in the right journald context (i.e.
  `journalctl -u phpfpm-nextcloud`).

  While Nextcloud (IIRC) uses a custom error handler for most things, I
  think this is a reasonable hardening on top. The only case I can think
  of where this would make a difference in practice is if people have badly
  messed up patches with Syntax errors.
---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 8b6aed3d5f63..043f8df7ef82 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -23,7 +23,6 @@ let
     "opcache.revalidate_freq" = "1";
     "opcache.fast_shutdown" = "1";
     "openssl.cafile" = config.security.pki.caBundle;
-    catch_workers_output = "yes";
   };
 
   appStores = {
@@ -1245,6 +1244,7 @@ in
             upload_max_filesize = cfg.maxUploadSize;
             post_max_size = cfg.maxUploadSize;
             memory_limit = cfg.maxUploadSize;
+            error_log = "syslog";
           }
           (lib.mkIf cfg.caching.apcu {
             "apc.enable_cli" = "1";
