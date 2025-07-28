From: "Felix Uhl" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission: always create required dirs
Date: Mon, 28 Jul 2025 20:13:15 +0000
Message-ID: <429181.patch.3f0d1909eceb@nixpkgs.nixlore.dev>
In-Reply-To: <429181@nixpkgs.nixlore.dev>
References: <429181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429181/commits/3f0d1909ecebfefefccc010da2818d95d15c3204
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #183429
---
 nixos/modules/services/torrent/transmission.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 8454910654bf..e3113e046745 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -230,7 +230,7 @@ in
 
       downloadDirPermissions = mkOption {
         type = with types; nullOr str;
-        default = null;
+        default = "700";
         example = "770";
         description = ''
           If not `null`, is used as the permissions
@@ -341,8 +341,7 @@ in
     # because BindPaths= needs these directories before.
     system.activationScripts.transmission-daemon = ''
       install -d -m 700 -o '${cfg.user}' -g '${cfg.group}' '${cfg.home}/${settingsDir}'
-    ''
-    + optionalString (cfg.downloadDirPermissions != null) ''
+
       install -d -m '${cfg.downloadDirPermissions}' -o '${cfg.user}' -g '${cfg.group}' '${cfg.settings.download-dir}'
 
       ${optionalString cfg.settings.incomplete-dir-enabled ''
