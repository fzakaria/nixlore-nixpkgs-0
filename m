From: "Bryan Tan" <bryantan@technius.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libretranslate: fix stdout logging
Date: Sat, 28 Feb 2026 21:00:43 +0000
Message-ID: <495306.patch.9b2d5d8cdbd7@nixpkgs.nixlore.dev>
In-Reply-To: <495306@nixpkgs.nixlore.dev>
References: <495306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495306/commits/9b2d5d8cdbd7c221d05cc44d7e99a2932cf2898b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the libretranslate service does not appear to output any
logs to the systemd journal, even though it prints log lines to stdout
when run outside of a systemd service. This commit fixes the problem by
setting PYTHONUNBUFFERED to disable Python's stdout buffering.

(cherry picked from commit 98a1f4602c40c3b8af79ae7c1c198db3c15ffc0a)
---
 nixos/modules/services/web-apps/libretranslate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
index 5ac68ad3c919..b243f42e8100 100644
--- a/nixos/modules/services/web-apps/libretranslate.nix
+++ b/nixos/modules/services/web-apps/libretranslate.nix
@@ -140,6 +140,7 @@ in
       wantedBy = [ "multi-user.target" ];
       environment = {
         HOME = cfg.dataDir;
+        PYTHONUNBUFFERED = "1"; # ensure stdout is logged to journal
       };
       serviceConfig = lib.mkMerge [
         {
