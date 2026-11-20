From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ibm-plex: fix update script for r-ryantm
Date: Fri, 20 Nov 2026 10:00:47 +0000
Message-ID: <590790.patch.4e110b354aea@nixpkgs.nixlore.dev>
In-Reply-To: <590790@nixpkgs.nixlore.dev>
References: <590790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590790/commits/4e110b354aea086c7a683ed2eab990630e9f9b66
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update bot runs the script from a directory different to the package
directory and the resolution of "fonts.nix" fails.
---
 pkgs/by-name/ib/ibm-plex/update.py | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ib/ibm-plex/update.py b/pkgs/by-name/ib/ibm-plex/update.py
index 17e8493110c8..eba574358e6c 100755
--- a/pkgs/by-name/ib/ibm-plex/update.py
+++ b/pkgs/by-name/ib/ibm-plex/update.py
@@ -4,7 +4,11 @@ import json
 import subprocess
 import urllib.request
 
-fonts_file = "fonts.nix"
+from pathlib import Path
+
+SCRIPT_DIR = Path(__file__).resolve().parent
+
+fonts_file = SCRIPT_DIR / "fonts.nix"
 fonts_data = json.loads(
     subprocess.check_output(["nix", "eval", "--json", "-f", fonts_file])
 )
