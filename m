From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5: fix updateScript
Date: Sat, 28 Mar 2026 10:07:33 +0000
Message-ID: <504332.patch.b163ec7789cb@nixpkgs.nixlore.dev>
In-Reply-To: <504332@nixpkgs.nixlore.dev>
References: <504332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504332/commits/b163ec7789cb859016a0dfc6cbd7da6eb1ce4cc8
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/update.py | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/update.py b/pkgs/tools/inputmethods/fcitx5/update.py
index 5da7d34a51a6..74c0a8311603 100755
--- a/pkgs/tools/inputmethods/fcitx5/update.py
+++ b/pkgs/tools/inputmethods/fcitx5/update.py
@@ -23,21 +23,26 @@ REPOS = [
         ( "fcitx", "fcitx5-table-extra" ),
         ( "fcitx", "fcitx5-table-other" ),
         ( "fcitx", "fcitx5-unikey" ),
-        ( "fcitx", "fcitx5-unikey" )
+        ( "fcitx", "fcitx5-unikey" ),
 
         ( "ray2501", "fcitx5-array" )
         ]
 
-OWNER = "fcitx"
+QT_REPOS = [
+        "fcitx5-chinese-addons",
+        "fcitx5-configtool",
+        "fcitx5-qt",
+        "fcitx5-unikey",
+        ]
 
-def get_latest_tag(repo, owner=OWNER):
+def get_latest_tag(repo, owner):
     r = requests.get('https://api.github.com/repos/{}/{}/tags'.format(owner,repo))
     return r.json()[0].get("name")
 
 def main():
     for (owner, repo) in REPOS:
         rev = get_latest_tag(repo, owner)
-        if repo == "fcitx5-qt":
+        if repo in QT_REPOS:
             subprocess.run(["nix-update", "--commit", "--version", rev, "qt6Packages.{}".format(repo)])
         else:
             subprocess.run(["nix-update", "--commit", "--version", rev, repo])
