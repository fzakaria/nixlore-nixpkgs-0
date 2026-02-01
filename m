From: "Bryan Tan" <bryantan@technius.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libretranslate: fix stdout logging
Date: Sun, 01 Feb 2026 04:47:16 +0000
Message-ID: <485838.patch.98a1f4602c40@nixpkgs.nixlore.dev>
In-Reply-To: <485838@nixpkgs.nixlore.dev>
References: <485838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485838/commits/98a1f4602c40c3b8af79ae7c1c198db3c15ffc0a
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the libretranslate service does not appear to output any
logs to the systemd journal, even though it prints log lines to stdout
when run outside of a systemd service. This commit fixes the problem by
setting PYTHONUNBUFFERED to disable Python's stdout buffering.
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
