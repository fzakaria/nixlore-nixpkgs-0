From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] beets: small passthru reformatting
Date: Thu, 16 Oct 2025 10:15:14 +0000
Message-ID: <452540.patch.b81743dbce76@nixpkgs.nixlore.dev>
In-Reply-To: <452540@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540/commits/b81743dbce76bfaf01903cbac5ed5dad29977a15
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/common.nix | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index 132a8f5aebbe..decd9c2b1313 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -232,25 +232,27 @@ python3Packages.buildPythonApplication {
     env EDITOR=true "$out/bin/beet" config -e
   '';
 
-  passthru.plugins = allPlugins;
-
-  passthru.tests.gstreamer =
-    runCommand "beets-gstreamer-test"
-      {
-        meta.timeout = 60;
-      }
-      ''
+  passthru = {
+    plugins = allPlugins;
+    tests = {
+      gstreamer =
+        runCommand "beets-gstreamer-test"
+          {
+            meta.timeout = 60;
+          }
+          ''
             set -euo pipefail
             export HOME=$(mktemp -d)
             mkdir $out
 
             cat << EOF > $out/config.yaml
-        replaygain:
-          backend: gstreamer
-        EOF
-
+            replaygain:
+              backend: gstreamer
+            EOF
             ${beets}/bin/beet -c $out/config.yaml > /dev/null
-      '';
+          '';
+    };
+  };
 
   meta = {
     description = "Music tagger and library organizer";
