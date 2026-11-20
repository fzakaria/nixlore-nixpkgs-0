From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ibm-plex: update update script to check name and tag
Date: Fri, 20 Nov 2026 10:00:48 +0000
Message-ID: <590790.patch.78a5bb0c7272@nixpkgs.nixlore.dev>
In-Reply-To: <590790@nixpkgs.nixlore.dev>
References: <590790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590790/commits/78a5bb0c7272748f7f4412a084630dfc630396ae
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent release of `ibm/plex-sans-variable@0.3.1` was released with
the tag `ibm/plex-sans-condensed`, so we need to check the name
and tag to accurately pick up the update.
---
 pkgs/by-name/ib/ibm-plex/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ib/ibm-plex/update.py b/pkgs/by-name/ib/ibm-plex/update.py
index eba574358e6c..14ea52557ba8 100755
--- a/pkgs/by-name/ib/ibm-plex/update.py
+++ b/pkgs/by-name/ib/ibm-plex/update.py
@@ -22,7 +22,7 @@ for font in fonts_data.keys():
     current_version = fonts_data.get(font, {}).get("version")
 
     latest_release = next(
-        (r for r in releases if r["tag_name"].lower().startswith(font_tag)), None
+        (r for r in releases if r["tag_name"].lower().startswith(font_tag) or r["name"].lower().startswith(font_tag)), None
     )
 
     if latest_release is None:
