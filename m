From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/59] octavePackages.video: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:19 +0000
Message-ID: <508480.patch.39389897b8b1@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/39389897b8b1742148f3e8e147339e9826197805
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/vi/video/package.nix              | 52 +++++++++++++++++++
 .../octave-modules/video/default.nix          | 52 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/vi/video/package.nix
 delete mode 100644 pkgs/development/octave-modules/video/default.nix

diff --git a/pkgs/development/octave-modules/by-name/vi/video/package.nix b/pkgs/development/octave-modules/by-name/vi/video/package.nix
new file mode 100644
index 000000000000..17905bea3be4
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/vi/video/package.nix
@@ -0,0 +1,52 @@
+{
+  buildOctavePackage,
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  autoconf,
+  automake,
+  ffmpeg_7,
+}:
+
+buildOctavePackage rec {
+  pname = "video";
+  version = "2.1.3";
+
+  src = fetchFromGitHub {
+    owner = "Andy1978";
+    repo = "octave-video";
+    tag = version;
+    hash = "sha256-fn9LNfuS9dSStBfzBjRRkvP50JJ5K+Em02J9+cHqt6w=";
+  };
+
+  preBuild = ''
+    pushd src
+    patchShebangs bootstrap configure
+    ./bootstrap
+    ./configure
+    popd
+
+    tar --transform 's,^,video-${version}/,' -cz * -f video-${version}.tar.gz
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    automake
+  ];
+
+  propagatedBuildInputs = [
+    ffmpeg_7
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/video/";
+    license = with lib.licenses; [
+      gpl3Plus
+      bsd3
+    ];
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Wrapper for OpenCV's CvCapture_FFMPEG and CvVideoWriter_FFMPEG";
+  };
+}
diff --git a/pkgs/development/octave-modules/video/default.nix b/pkgs/development/octave-modules/video/default.nix
deleted file mode 100644
index 17905bea3be4..000000000000
--- a/pkgs/development/octave-modules/video/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  buildOctavePackage,
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  autoconf,
-  automake,
-  ffmpeg_7,
-}:
-
-buildOctavePackage rec {
-  pname = "video";
-  version = "2.1.3";
-
-  src = fetchFromGitHub {
-    owner = "Andy1978";
-    repo = "octave-video";
-    tag = version;
-    hash = "sha256-fn9LNfuS9dSStBfzBjRRkvP50JJ5K+Em02J9+cHqt6w=";
-  };
-
-  preBuild = ''
-    pushd src
-    patchShebangs bootstrap configure
-    ./bootstrap
-    ./configure
-    popd
-
-    tar --transform 's,^,video-${version}/,' -cz * -f video-${version}.tar.gz
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-  ];
-
-  propagatedBuildInputs = [
-    ffmpeg_7
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/video/";
-    license = with lib.licenses; [
-      gpl3Plus
-      bsd3
-    ];
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Wrapper for OpenCV's CvCapture_FFMPEG and CvVideoWriter_FFMPEG";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 615a60953252..ca675c01b759 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      video = callPackage ../development/octave-modules/video { };
-
       windows = callPackage ../development/octave-modules/windows { };
 
       zeromq = callPackage ../development/octave-modules/zeromq {
