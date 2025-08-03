From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mpd-small: move to pkgs/by-name
Date: Sun, 03 Aug 2025 17:00:18 +0000
Message-ID: <430697.patch.4ef842967118@nixpkgs.nixlore.dev>
In-Reply-To: <430697@nixpkgs.nixlore.dev>
References: <430697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430697/commits/4ef842967118f49fc1e509326b99adcef718d181
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-small/package.nix | 43 +++++++++++++++++++++++++++
 pkgs/servers/mpd/default.nix          | 37 -----------------------
 pkgs/top-level/all-packages.nix       |  1 -
 3 files changed, 43 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/mp/mpd-small/package.nix

diff --git a/pkgs/by-name/mp/mpd-small/package.nix b/pkgs/by-name/mp/mpd-small/package.nix
new file mode 100644
index 000000000000..f1f71daf0de1
--- /dev/null
+++ b/pkgs/by-name/mp/mpd-small/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  mpdWithFeatures,
+}:
+
+mpdWithFeatures {
+  features = [
+    "webdav"
+    "curl"
+    "mms"
+    "bzip2"
+    "zzip"
+    "nfs"
+    "audiofile"
+    "faad"
+    "flac"
+    "gme"
+    "mpg123"
+    "opus"
+    "vorbis"
+    "vorbisenc"
+    "lame"
+    "libsamplerate"
+    "shout"
+    "libmpdclient"
+    "id3tag"
+    "expat"
+    "pcre"
+    "sqlite"
+    "qobuz"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "alsa"
+    "systemd"
+    "syslog"
+    "io_uring"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "mad"
+    "jack"
+  ];
+}
diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 7fb365c91086..e978ff994965 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -293,42 +293,5 @@ let
 in
 {
   mpd = run { };
-  mpd-small = run {
-    features = [
-      "webdav"
-      "curl"
-      "mms"
-      "bzip2"
-      "zzip"
-      "nfs"
-      "audiofile"
-      "faad"
-      "flac"
-      "gme"
-      "mpg123"
-      "opus"
-      "vorbis"
-      "vorbisenc"
-      "lame"
-      "libsamplerate"
-      "shout"
-      "libmpdclient"
-      "id3tag"
-      "expat"
-      "pcre"
-      "sqlite"
-      "qobuz"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "alsa"
-      "systemd"
-      "syslog"
-      "io_uring"
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      "mad"
-      "jack"
-    ];
-  };
   mpdWithFeatures = run;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a2b319170a0..4eabe9e214c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10224,7 +10224,6 @@ with pkgs;
     (callPackages ../servers/mpd {
     })
     mpd
-    mpd-small
     mpdWithFeatures
     ;
 
