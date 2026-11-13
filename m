From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwarf-fortress: 53.16 -> 53.17
Date: Fri, 13 Nov 2026 05:44:21 +0000
Message-ID: <587517.patch.4b2c345049fa@nixpkgs.nixlore.dev>
In-Reply-To: <587517@nixpkgs.nixlore.dev>
References: <587517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587517/commits/4b2c345049faf0ec71e1f9da9ef4a28916c10b78
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwarf-fortress/df.lock.json | 18 +++++++++---------
 pkgs/by-name/dw/dwarf-fortress/game.nix     | 14 +++++++++-----
 2 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/dw/dwarf-fortress/df.lock.json b/pkgs/by-name/dw/dwarf-fortress/df.lock.json
index af9b1a77aad7..8508cdeb5abf 100644
--- a/pkgs/by-name/dw/dwarf-fortress/df.lock.json
+++ b/pkgs/by-name/dw/dwarf-fortress/df.lock.json
@@ -1,28 +1,28 @@
 {
   "game": {
     "latest": {
-      "linux": "53.16",
+      "linux": "53.17",
       "darwin": "0.47.05"
     },
     "versions": {
-      "53.16": {
+      "53.17": {
         "df": {
-          "version": "53.16",
+          "version": "53.17",
           "urls": {
             "linux": {
-              "url": "https://www.bay12games.com/dwarves/df_53_16_linux.tar.bz2",
-              "outputHash": "sha256-L5wBNLJGXMy3BbjT4yLN/wffc3T/v6//6PmC8u9+fn0="
+              "url": "https://www.bay12games.com/dwarves/df_53_17_linux.tar.bz2",
+              "outputHash": "sha256-htvyAwgF+JHos+m00N5AWrwcR3s0PSlZ7l8gW3m2nKM="
             }
           }
         },
         "hack": {
-          "version": "53.16-r1.1",
+          "version": "53.17-r1",
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
-            "revision": "53.16-r1.1",
-            "outputHash": "sha256-ex6//9ylounbyHVpgyDWLLCCibvu59NOXmpComn4cGg="
+            "revision": "53.17-r1",
+            "outputHash": "sha256-DwRo0hwHLZBNc8XyXpODF/8YoONi+arPwejIWtEHbPk="
           },
-          "xmlRev": "1dd01aad64219afa0578f1328cf15bd0c6006d5a"
+          "xmlRev": "611369f12c5f214e0f8114900398ba74e8a2dd2f"
         }
       },
       "52.05": {
diff --git a/pkgs/by-name/dw/dwarf-fortress/game.nix b/pkgs/by-name/dw/dwarf-fortress/game.nix
index e5d52e9cb85a..140415844737 100644
--- a/pkgs/by-name/dw/dwarf-fortress/game.nix
+++ b/pkgs/by-name/dw/dwarf-fortress/game.nix
@@ -31,6 +31,7 @@ let
     optionals
     optionalString
     splitVersion
+    versionAtLeast
     toInt
     ;
 
@@ -136,12 +137,11 @@ stdenv.mkDerivation {
     md5sum $exe | awk '{ print $1 }' > $out/hash.md5.orig
     echo "Original MD5: $(<$out/hash.md5.orig)" >&2
   ''
+  # @matthewbauer: My custom unfucked dwarfort.exe for macOS. Can't use
+  # absolute paths because original doesn't have enough
+  # header space. Someone plz break into Tarn's house & put
+  # -headerpad_max_install_names into his LDFLAGS.
   + optionalString stdenv.hostPlatform.isDarwin ''
-    # My custom unfucked dwarfort.exe for macOS. Can't use
-    # absolute paths because original doesn't have enough
-    # header space. Someone plz break into Tarn's house & put
-    # -headerpad_max_install_names into his LDFLAGS.
-
     ln -s ${getLib ncurses}/lib/libncurses.dylib $out/libs
     ln -s ${getLib gcc.cc}/lib/libstdc++.6.dylib $out/libs
     ln -s ${getLib gcc.cc}/lib/libgcc_s.1.dylib $out/libs
@@ -154,6 +154,10 @@ stdenv.mkDerivation {
               @executable_path/libs/libstdc++.6.dylib \
       $exe
   ''
+  # fmod has the wrong version in 53.17 so autoPatchelf fails
+  + optionalString (versionAtLeast dfVersion "53.17" && stdenv.hostPlatform.isLinux) ''
+    patchelf --replace-needed libfmod.so.13 libfmod.so.14 $out/libfmod_plugin.so
+  ''
   + ''
     runHook postInstall
   '';
