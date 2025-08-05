From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squishyball: migrate to by-name
Date: Tue, 05 Aug 2025 22:24:57 +0000
Message-ID: <431283.patch.38c7c217aa43@nixpkgs.nixlore.dev>
In-Reply-To: <431283@nixpkgs.nixlore.dev>
References: <431283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431283/commits/38c7c217aa43e10fb7592cb8e4ba8184cb27fd65
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

squishyball: unstable-2020-11-23 -> unstable-2021-01-05
---
 .../audio/squishyball/default.nix             | 80 -------------------
 .../audio/squishyball/gnu-screen.patch        | 20 -----
 pkgs/by-name/sq/squishyball/gnu-screen.patch  | 20 +++++
 pkgs/by-name/sq/squishyball/package.nix       | 80 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 5 files changed, 100 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/applications/audio/squishyball/default.nix
 delete mode 100644 pkgs/applications/audio/squishyball/gnu-screen.patch
 create mode 100644 pkgs/by-name/sq/squishyball/gnu-screen.patch
 create mode 100644 pkgs/by-name/sq/squishyball/package.nix

diff --git a/pkgs/applications/audio/squishyball/default.nix b/pkgs/applications/audio/squishyball/default.nix
deleted file mode 100644
index 4e0f8ffb0e2b..000000000000
--- a/pkgs/applications/audio/squishyball/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoreconfHook,
-  fetchFromGitLab,
-  fetchpatch,
-  flac,
-  libao,
-  libvorbis,
-  ncurses,
-  opusfile,
-  pkg-config,
-}:
-
-stdenv.mkDerivation {
-  pname = "squishyball";
-  version = "unstable-2020-11-23";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xiph.org";
-    owner = "xiph";
-    repo = "squishyball";
-    rev = "27590fe6bac545e2dd3eacf048edbd969682263a";
-    sha256 = "07zs8wx1ahf3q505fk9b6cgzlkhnayfsscch46yy9s1wgxgphj7s";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    flac
-    libao
-    libvorbis
-    ncurses
-    opusfile
-  ];
-
-  patches = [
-    ./gnu-screen.patch
-
-    # Patch pending upstream inclusion for ncurses-6.3 support:
-    #  https://gitlab.xiph.org/xiph/squishyball/-/issues/1
-    (fetchpatch {
-      name = "ncurses-6.3.patch";
-      url = "https://gitlab.xiph.org/xiph/squishyball/uploads/5609ceaf85ebb6dc297c0efe61b9a1b7/0001-mincurses.c-use-ncurses-API-to-enter-raw-mode-ncurse.patch";
-      sha256 = "06llp7cd77f4vvhz8qdld551dnlpjxf98j7rmp3i1x1kng4f0iy3";
-    })
-  ];
-
-  postInstall = ''
-    # Why doesn’t this happen automagically?
-    mkdir -p $out/share/man/man1
-    cp squishyball.1 $out/share/man/man1
-  '';
-
-  meta = with lib; {
-    description = "Tool to perform sample comparison testing on the command line";
-    longDescription = ''
-      squishyball is a simple command-line utility for performing
-      double-blind A/B, A/B/X or X/X/Y testing on the command line.
-      The user specifies two input files to be compared and uses the
-      keyboard during playback to flip between the randomized samples
-      to perform on-the-fly compar‐ isons.  After a predetermined
-      number of trials, squishyball prints the trial results to
-      stdout and exits.  Results (stdout) may be redirected to a file
-      without affecting interactive use of the terminal.
-
-      squishyball can also be used to perform casual, non-randomized
-      comparisons of groups of up to ten samples; this is the default
-      mode of operation.
-    '';
-    homepage = "https://gitlab.xiph.org/xiph/squishyball";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ michalrus ];
-    platforms = platforms.linux;
-    mainProgram = "squishyball";
-  };
-}
diff --git a/pkgs/applications/audio/squishyball/gnu-screen.patch b/pkgs/applications/audio/squishyball/gnu-screen.patch
deleted file mode 100644
index addc30d604c6..000000000000
--- a/pkgs/applications/audio/squishyball/gnu-screen.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff -Naur a/main.c b/main.c
---- a/main.c	2016-09-06 13:37:32.259895631 +0200
-+++ b/main.c	2016-09-07 01:41:51.014309863 +0200
-@@ -693,6 +693,11 @@
-     }
- 
-     /* set up terminal */
-+    if (!strncmp(getenv("TERM"), "screen", 6)) {
-+      char term[256];
-+      snprintf(term, sizeof(term), "xterm%s", getenv("TERM") + 6);
-+      setenv("TERM", term, 1);
-+    }
-     atexit(min_panel_remove);
-     panel_init(pcm, test_files, test_mode, start, end>0 ? end : len, len,
-                beep_mode, restart_mode, tests, running_score);
-@@ -1170,4 +1175,3 @@
-     fprintf(stderr,"Done.\n");
-   return 0;
- }
--
diff --git a/pkgs/by-name/sq/squishyball/gnu-screen.patch b/pkgs/by-name/sq/squishyball/gnu-screen.patch
new file mode 100644
index 000000000000..addc30d604c6
--- /dev/null
+++ b/pkgs/by-name/sq/squishyball/gnu-screen.patch
@@ -0,0 +1,20 @@
+diff -Naur a/main.c b/main.c
+--- a/main.c	2016-09-06 13:37:32.259895631 +0200
++++ b/main.c	2016-09-07 01:41:51.014309863 +0200
+@@ -693,6 +693,11 @@
+     }
+ 
+     /* set up terminal */
++    if (!strncmp(getenv("TERM"), "screen", 6)) {
++      char term[256];
++      snprintf(term, sizeof(term), "xterm%s", getenv("TERM") + 6);
++      setenv("TERM", term, 1);
++    }
+     atexit(min_panel_remove);
+     panel_init(pcm, test_files, test_mode, start, end>0 ? end : len, len,
+                beep_mode, restart_mode, tests, running_score);
+@@ -1170,4 +1175,3 @@
+     fprintf(stderr,"Done.\n");
+   return 0;
+ }
+-
diff --git a/pkgs/by-name/sq/squishyball/package.nix b/pkgs/by-name/sq/squishyball/package.nix
new file mode 100644
index 000000000000..224c754dab7a
--- /dev/null
+++ b/pkgs/by-name/sq/squishyball/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  fetchFromGitLab,
+  fetchpatch,
+  flac,
+  libao,
+  libvorbis,
+  ncurses,
+  opusfile,
+  pkg-config,
+}:
+
+stdenv.mkDerivation {
+  pname = "squishyball";
+  version = "unstable-2021-01-05";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xiph.org";
+    owner = "xiph";
+    repo = "squishyball";
+    rev = "d3525c015abf123d55a7a209a40976538be9d402";
+    hash = "sha256-2tzfTPwfC/FE+nsXIkIyHSKXNkGwVPfERkFW83py1Dk=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    flac
+    libao
+    libvorbis
+    ncurses
+    opusfile
+  ];
+
+  patches = [
+    ./gnu-screen.patch
+
+    # Patch pending upstream inclusion for ncurses-6.3 support:
+    #  https://gitlab.xiph.org/xiph/squishyball/-/issues/1
+    (fetchpatch {
+      name = "ncurses-6.3.patch";
+      url = "https://gitlab.xiph.org/xiph/squishyball/uploads/5609ceaf85ebb6dc297c0efe61b9a1b7/0001-mincurses.c-use-ncurses-API-to-enter-raw-mode-ncurse.patch";
+      sha256 = "06llp7cd77f4vvhz8qdld551dnlpjxf98j7rmp3i1x1kng4f0iy3";
+    })
+  ];
+
+  postInstall = ''
+    # Why doesn’t this happen automagically?
+    mkdir -p $out/share/man/man1
+    cp squishyball.1 $out/share/man/man1
+  '';
+
+  meta = {
+    description = "Tool to perform sample comparison testing on the command line";
+    longDescription = ''
+      squishyball is a simple command-line utility for performing
+      double-blind A/B, A/B/X or X/X/Y testing on the command line.
+      The user specifies two input files to be compared and uses the
+      keyboard during playback to flip between the randomized samples
+      to perform on-the-fly compar‐ isons.  After a predetermined
+      number of trials, squishyball prints the trial results to
+      stdout and exits.  Results (stdout) may be redirected to a file
+      without affecting interactive use of the terminal.
+
+      squishyball can also be used to perform casual, non-randomized
+      comparisons of groups of up to ten samples; this is the default
+      mode of operation.
+    '';
+    homepage = "https://gitlab.xiph.org/xiph/squishyball";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ michalrus ];
+    platforms = lib.platforms.linux;
+    mainProgram = "squishyball";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5838fe9df80a..579014146b1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13443,10 +13443,6 @@ with pkgs;
 
   spotify-qt = qt6Packages.callPackage ../applications/audio/spotify-qt { };
 
-  squishyball = callPackage ../applications/audio/squishyball {
-    ncurses = ncurses5;
-  };
-
   sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi { };
 
   stag = callPackage ../applications/misc/stag {
