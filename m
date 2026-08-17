From: "utopiatopia" <98685984+utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-editor: 31.0.0 -> 31.6.0
Date: Mon, 17 Aug 2026 02:21:35 +0000
Message-ID: <553500.patch.21d75bcb5f83@nixpkgs.nixlore.dev>
In-Reply-To: <553500@nixpkgs.nixlore.dev>
References: <553500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553500/commits/21d75bcb5f83d2e90d1c98921d884c41a8ceb24a
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-editor/lock.json   | 12 ------------
 pkgs/by-name/au/auto-editor/package.nix | 11 +++++++----
 2 files changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/au/auto-editor/lock.json b/pkgs/by-name/au/auto-editor/lock.json
index ebd8ca81862d..09a930206910 100644
--- a/pkgs/by-name/au/auto-editor/lock.json
+++ b/pkgs/by-name/au/auto-editor/lock.json
@@ -1,17 +1,5 @@
 {
   "depends": [
-    {
-      "method": "fetchzip",
-      "path": "/nix/store/63sp165yl6is029c8g5cn3550vq8pp1x-source",
-      "rev": "e9f0c49b234fd4a2038b752ab02703288346ce98",
-      "sha256": "1rwr4d150l0v14ccmwr13zi6fr8din1h8spivmxwkcfa66jm73j1",
-      "url": "https://github.com/WyattBlue/csort/archive/e9f0c49b234fd4a2038b752ab02703288346ce98.tar.gz",
-      "ref": "1.0.0",
-      "packages": [
-        "csort"
-      ],
-      "srcDir": "src"
-    },
     {
       "method": "fetchzip",
       "path": "/nix/store/f2xp1v0vnplwfjnk8nqsi7gd9pnb9gcv-source",
diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
index e4f4af57f247..228f79b38ac1 100644
--- a/pkgs/by-name/au/auto-editor/package.nix
+++ b/pkgs/by-name/au/auto-editor/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildNimPackage,
   fetchFromGitHub,
 
@@ -10,6 +11,7 @@
   x264,
   dav1d,
   zlib,
+  alsa-lib,
 
   python3,
   python3Packages,
@@ -17,25 +19,26 @@
 
 buildNimPackage rec {
   pname = "auto-editor";
-  version = "31.0.0";
+  version = "31.6.0";
 
   src = fetchFromGitHub {
     owner = "WyattBlue";
     repo = "auto-editor";
     tag = version;
-    hash = "sha256-25xzVaG9seu4hE5rc776lvNucf8lsEDvjkQPbFzjgII=";
+    hash = "sha256-N7pQQD6SVl566z3ud3yY/EFiSbIVRFWwNtlJPTPSgsI=";
   };
 
   lockFile = ./lock.json;
 
   buildInputs = [
     ffmpeg-full
-    lame
+    lame # Upstream uses a minimal, unpackaged fork of `lame` named `lamer`.
     libopus
     x264
     dav1d
     zlib
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib;
 
   env = {
     # Nothing should be dynamically linked, as ffmpeg should already link it.
