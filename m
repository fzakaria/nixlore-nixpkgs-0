From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] electron-source_{43,44}: fix build
Date: Mon, 23 Nov 2026 10:52:12 +0000
Message-ID: <592075.patch.f017d5d0c443@nixpkgs.nixlore.dev>
In-Reply-To: <592075@nixpkgs.nixlore.dev>
References: <592075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592075/commits/f017d5d0c4438e7033c5b4f033ba1443538a2399
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 43.8.5 and 44.11.5 electron patches files in src/media/test/data

(cherry picked from commit d4eba692bd24a99234cc685478a84aa3151d9677)
---
 pkgs/by-name/gc/gclient2nix/gclient2nix.py | 2 +-
 pkgs/development/tools/electron/info.json  | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gc/gclient2nix/gclient2nix.py b/pkgs/by-name/gc/gclient2nix/gclient2nix.py
index d0c27c8fd397..bcc62f9185a0 100755
--- a/pkgs/by-name/gc/gclient2nix/gclient2nix.py
+++ b/pkgs/by-name/gc/gclient2nix/gclient2nix.py
@@ -177,7 +177,7 @@ class GitilesRepo(Repo):
             self.args["postFetch"] += "rm -r $out/content/test/data; "
             self.args["postFetch"] += "rm -rf $out/courgette/testdata; "
             self.args["postFetch"] += "rm -r $out/extensions/test/data; "
-            self.args["postFetch"] += "rm -r $out/media/test/data; "
+            self.args["postFetch"] += "rm -r $(find $out/media/test/data -mindepth 1 -maxdepth 1 ! -name README.md ! -name trun_overflow.mp4); "
 
     def get_file(self, filepath: str) -> str:
         rev_or_tag = self.args['rev'] if 'rev' in self.args else f"refs/tags/{self.args['tag']}"
diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index ba49db35d656..703e627d02f1 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -15,8 +15,8 @@
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-S1dNeHATdNesZCAskUoDpeTByyK3ha1Bp2st0h5t95M=",
-                    "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
+                    "hash": "sha256-VCmbtrMoJbbfu8/YYAgyIuxQLJBjW4aPBx34VKu+LOU=",
+                    "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $(find $out/media/test/data -mindepth 1 -maxdepth 1 ! -name README.md ! -name trun_overflow.mp4); ",
                     "tag": "150.0.7871.250",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
@@ -1462,8 +1462,8 @@
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-7xHMDW7T9U1mxXzulkreT+nnYa/S6oR0DUCWWXd0iKE=",
-                    "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
+                    "hash": "sha256-//r8o/F25Pea3vr8QwQBOJHmZ4/f1VeXxffMx0amy5E=",
+                    "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $(find $out/media/test/data -mindepth 1 -maxdepth 1 ! -name README.md ! -name trun_overflow.mp4); ",
                     "tag": "152.0.7977.169",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
