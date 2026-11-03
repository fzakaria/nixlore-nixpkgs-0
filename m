From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: preserve settings file permissions
Date: Tue, 03 Nov 2026 22:04:38 +0000
Message-ID: <582846.patch.2db9b09697f7@nixpkgs.nixlore.dev>
In-Reply-To: <582846@nixpkgs.nixlore.dev>
References: <582846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582846/commits/2db9b09697f78e4071f87af5275688b825dd5a50
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserve the existing mode so replacing `settings.json` cannot expose
private settings through the process umask
---
 pkgs/by-name/di/discord/disable-breaking-updates.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/di/discord/disable-breaking-updates.py b/pkgs/by-name/di/discord/disable-breaking-updates.py
index 3e306be4731a..09f192c75b8b 100644
--- a/pkgs/by-name/di/discord/disable-breaking-updates.py
+++ b/pkgs/by-name/di/discord/disable-breaking-updates.py
@@ -14,6 +14,7 @@ This will dramatically improve the experience :
 
 import json
 import os
+import stat
 import sys
 from pathlib import Path
 
@@ -57,6 +58,8 @@ if missing_settings:
     os.makedirs(os.path.dirname(settings_path), exist_ok=True)
 
     with settings_path_temp.open("w", encoding="utf-8") as settings_file_temp:
+        if settings_path.exists():
+            os.fchmod(settings_file_temp.fileno(), stat.S_IMODE(settings_path.stat().st_mode))
         json.dump(settings, settings_file_temp, indent=2)
 
     settings_path_temp.rename(settings_path)
