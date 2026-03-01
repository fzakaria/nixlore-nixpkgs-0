From: "utopiatopia" <98685984+utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-editor: 29.7.0->30.1.0
Date: Sun, 01 Mar 2026 06:25:02 +0000
Message-ID: <495447.patch.a98b5b919ac0@nixpkgs.nixlore.dev>
In-Reply-To: <495447@nixpkgs.nixlore.dev>
References: <495447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495447/commits/a98b5b919ac0bad5f71bb46b620485d31973620f
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-editor/lock.json   | 29 +++++++++++++------
 pkgs/by-name/au/auto-editor/package.nix | 37 +++++++------------------
 2 files changed, 30 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/au/auto-editor/lock.json b/pkgs/by-name/au/auto-editor/lock.json
index e772f3c9743b..0190a828e225 100644
--- a/pkgs/by-name/au/auto-editor/lock.json
+++ b/pkgs/by-name/au/auto-editor/lock.json
@@ -3,10 +3,9 @@
     {
       "method": "fetchzip",
       "path": "/nix/store/w556rbsnv2fxb229av2iq180ri9x0d9j-source",
-      "rev": "77469f58916369bc3863194cabb05238577fb257",
+      "rev": "77469f5",
       "sha256": "18wjz5yqzr1dz6286p2w02fk2xjr54l477g90bz4pskjcqrqnjbv",
-      "url": "https://github.com/khchen/tinyre/archive/77469f58916369bc3863194cabb05238577fb257.tar.gz",
-      "ref": "1.6.0",
+      "url": "https://github.com/khchen/tinyre/archive/77469f5.tar.gz",
       "packages": [
         "tinyre"
       ],
@@ -14,15 +13,27 @@
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/6aph9sfwcws7pd2725fwjnibdfrv7qmw-source",
-      "rev": "f8f6bd34bfa3fe12c64b919059ad856a96efcba0",
-      "sha256": "11m1rb6rzk70kvskppf97ddzgf5fnh9crjziqc6hib0jgsm5d615",
-      "url": "https://github.com/nim-lang/checksums/archive/f8f6bd34bfa3fe12c64b919059ad856a96efcba0.tar.gz",
-      "ref": "v0.2.1",
+      "path": "/nix/store/63sp165yl6is029c8g5cn3550vq8pp1x-source",
+      "rev": "e9f0c49b234fd4a2038b752ab02703288346ce98",
+      "sha256": "1rwr4d150l0v14ccmwr13zi6fr8din1h8spivmxwkcfa66jm73j1",
+      "url": "https://github.com/WyattBlue/csort/archive/e9f0c49b234fd4a2038b752ab02703288346ce98.tar.gz",
+      "ref": "1.0.0",
       "packages": [
-        "checksums"
+        "csort"
       ],
       "srcDir": "src"
+    },
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/f2xp1v0vnplwfjnk8nqsi7gd9pnb9gcv-source",
+      "rev": "b3dbc9c4d08e58c5b7bfad6dc7ef2ee52f2f4c08",
+      "sha256": "1v4rz42lwcazs6isi3kmjylkisr84mh0kgmlqycx4i885dn3g0l4",
+      "url": "https://github.com/cheatfate/nimcrypto/archive/b3dbc9c4d08e58c5b7bfad6dc7ef2ee52f2f4c08.tar.gz",
+      "ref": "v0.7.3^{}",
+      "packages": [
+        "nimcrypto"
+      ],
+      "srcDir": ""
     }
   ]
 }
diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
index 045a066e1910..5ac76a2dbf9d 100644
--- a/pkgs/by-name/au/auto-editor/package.nix
+++ b/pkgs/by-name/au/auto-editor/package.nix
@@ -5,24 +5,13 @@
   buildNimPackage,
   fetchFromGitHub,
 
-  withHEVC ? true,
-  withWhisper ? false, # TODO: Investigate linker failure. See PR 476678
-  withVpx ? true,
-  withSvtAv1 ? true,
-  withCuda ? false,
-  withVpl ? stdenv.hostPlatform.isLinux,
-
   ffmpeg-full,
   yt-dlp,
   lame,
   libopus,
   libvpx,
   x264,
-  x265,
   dav1d,
-  svt-av1,
-  libvpl,
-  whisper-cpp,
 
   python3,
   python3Packages,
@@ -30,13 +19,13 @@
 
 buildNimPackage rec {
   pname = "auto-editor";
-  version = "29.7.0";
+  version = "30.1.0";
 
   src = fetchFromGitHub {
     owner = "WyattBlue";
     repo = "auto-editor";
     tag = version;
-    hash = "sha256-R1GnvFjC/nq/gIiX6rUxP7qR3IfpGfc4Ci28AIk4CfQ=";
+    hash = "sha256-p7sODoLyaRqmUDUM/zo/k4H0IBB4EHs3yOV0IUkHlVI=";
   };
 
   lockFile = ./lock.json;
@@ -47,20 +36,14 @@ buildNimPackage rec {
     libopus
     x264
     dav1d
-  ]
-  ++ lib.optionals withHEVC [ x265 ]
-  ++ lib.optionals withWhisper [ whisper-cpp ]
-  ++ lib.optionals withVpx [ libvpx ]
-  ++ lib.optionals withSvtAv1 [ svt-av1 ]
-  ++ lib.optionals withVpl [ libvpl ];
-
-  nimFlags =
-    lib.optionals withHEVC [ "-d:enable_hevc" ]
-    ++ lib.optionals withWhisper [ "-d:enable_whisper" ]
-    ++ lib.optionals withVpx [ "-d:enable_vpx" ]
-    ++ lib.optionals withSvtAv1 [ "-d:enable_svtav1" ]
-    ++ lib.optionals withCuda [ "-d:enable_cuda" ]
-    ++ lib.optionals withVpl [ "-d:enable_vpl" ];
+  ];
+
+  # Nothing should be dynamically linked, as ffmpeg should already link it.
+  DISABLE_HEVC = "1";
+  DISABLE_WHISPER = "1";
+  DISABLE_VPX = "1";
+  DISABLE_SVTAV1 = "1";
+  DISABLE_VPL = "1";
 
   postPatch = ''
     substituteInPlace src/log.nim \
