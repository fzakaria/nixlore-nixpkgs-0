From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcitx5: remove update script
Date: Sat, 05 Dec 2026 11:52:05 +0000
Message-ID: <597903.patch.051d11aeeb6f@nixpkgs.nixlore.dev>
In-Reply-To: <597903@nixpkgs.nixlore.dev>
References: <597903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597903/commits/051d11aeeb6fbdf1a5e55d9616ac6985ecb42869
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script isn't needed for current update bot which breaks the fcitx5
main package autoupdate from r-rynatm as well.
---
 pkgs/by-name/fc/fcitx5/package.nix |  1 -
 pkgs/by-name/fc/fcitx5/update.py   | 51 ------------------------------
 2 files changed, 52 deletions(-)
 delete mode 100755 pkgs/by-name/fc/fcitx5/update.py

diff --git a/pkgs/by-name/fc/fcitx5/package.nix b/pkgs/by-name/fc/fcitx5/package.nix
index 37036adeca1c..e958507dcaee 100644
--- a/pkgs/by-name/fc/fcitx5/package.nix
+++ b/pkgs/by-name/fc/fcitx5/package.nix
@@ -106,7 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   passthru = {
-    updateScript = ./update.py;
     tests = {
       inherit (nixosTests) fcitx5;
     };
diff --git a/pkgs/by-name/fc/fcitx5/update.py b/pkgs/by-name/fc/fcitx5/update.py
deleted file mode 100755
index 74c0a8311603..000000000000
--- a/pkgs/by-name/fc/fcitx5/update.py
+++ /dev/null
@@ -1,51 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p nix-update python3Packages.requests
-
-import requests
-import subprocess
-
-REPOS = [
-        ( "fcitx", "libime" ),
-        ( "fcitx", "xcb-imdkit"),
-
-        ( "fcitx", "fcitx5" ),
-        ( "fcitx", "fcitx5-anthy" ),
-        ( "fcitx", "fcitx5-chewing" ),
-        ( "fcitx", "fcitx5-chinese-addons" ),
-        ( "fcitx", "fcitx5-configtool" ),
-        ( "fcitx", "fcitx5-gtk" ),
-        ( "fcitx", "fcitx5-hangul" ),
-        ( "fcitx", "fcitx5-lua" ),
-        ( "fcitx", "fcitx5-m17n" ),
-        ( "fcitx", "fcitx5-qt" ),
-        ( "fcitx", "fcitx5-rime" ),
-        ( "fcitx", "fcitx5-skk" ),
-        ( "fcitx", "fcitx5-table-extra" ),
-        ( "fcitx", "fcitx5-table-other" ),
-        ( "fcitx", "fcitx5-unikey" ),
-        ( "fcitx", "fcitx5-unikey" ),
-
-        ( "ray2501", "fcitx5-array" )
-        ]
-
-QT_REPOS = [
-        "fcitx5-chinese-addons",
-        "fcitx5-configtool",
-        "fcitx5-qt",
-        "fcitx5-unikey",
-        ]
-
-def get_latest_tag(repo, owner):
-    r = requests.get('https://api.github.com/repos/{}/{}/tags'.format(owner,repo))
-    return r.json()[0].get("name")
-
-def main():
-    for (owner, repo) in REPOS:
-        rev = get_latest_tag(repo, owner)
-        if repo in QT_REPOS:
-            subprocess.run(["nix-update", "--commit", "--version", rev, "qt6Packages.{}".format(repo)])
-        else:
-            subprocess.run(["nix-update", "--commit", "--version", rev, repo])
-
-if __name__ == "__main__":
-    main ()
