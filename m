From: "Alexandru Tocar" <alexandru.tocar@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] creek: 0.4.3 -> 0.4.4
Date: Mon, 27 Jul 2026 22:41:11 +0000
Message-ID: <546467.patch.535fbed729c3@nixpkgs.nixlore.dev>
In-Reply-To: <546467@nixpkgs.nixlore.dev>
References: <546467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546467/commits/535fbed729c349a53628579e565e85e18a039c3c
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...elimiter-and-reset-the-status-buffer.patch | 30 +++++++++++++++++++
 pkgs/by-name/cr/creek/build.zig.zon.nix       | 12 ++++----
 pkgs/by-name/cr/creek/package.nix             | 12 +++++---
 3 files changed, 44 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/cr/creek/0000-consume-status-line-delimiter-and-reset-the-status-buffer.patch

diff --git a/pkgs/by-name/cr/creek/0000-consume-status-line-delimiter-and-reset-the-status-buffer.patch b/pkgs/by-name/cr/creek/0000-consume-status-line-delimiter-and-reset-the-status-buffer.patch
new file mode 100644
index 000000000000..60929822dd0c
--- /dev/null
+++ b/pkgs/by-name/cr/creek/0000-consume-status-line-delimiter-and-reset-the-status-buffer.patch
@@ -0,0 +1,30 @@
+From 037d2d0a3b382743e5fd0a1a913b9c7df0921b81 Mon Sep 17 00:00:00 2001
+From: Alexandru Tocar <alexandru.tocar@outlook.com>
+Date: Tue, 28 Jul 2026 04:35:04 +0200
+Subject: [PATCH] fix: consume the status-line delimiter and reset the status
+ buffer
+
+---
+ src/Loop.zig | 9 ++++++---
+ 1 file changed, 6 insertions(+), 3 deletions(-)
+
+diff --git a/src/Loop.zig b/src/Loop.zig
+index e0cbd19..c3dce52 100644
+--- a/src/Loop.zig
++++ b/src/Loop.zig
+@@ -85,9 +85,12 @@ pub fn run(self: *Loop) !void {
+         if (fds[2].revents & posix.POLL.IN != 0) {
+             if (state.wayland.river_seat) |seat| {
+                 if (seat.focusedBar()) |bar| {
+-                    try seat.status_text.flush();
+-                    _ = try reader.interface.streamDelimiter(&seat.status_text, '\n');
+-                    try seat.status_text.flush();
++                    seat.status_text.end = 0;
++                    _ = reader.interface.streamDelimiter(&seat.status_text, '\n') catch |err| switch (err) {
++                        error.EndOfStream => return,
++                        else => |e| return e,
++                    };
++                    reader.interface.toss(1);
+ 
+                     render.renderText(bar, seat.status_text.buffered()) catch |err| {
+                         log.err("renderText failed for monitor {}: {s}", .{ bar.monitor.globalName, @errorName(err) });
diff --git a/pkgs/by-name/cr/creek/build.zig.zon.nix b/pkgs/by-name/cr/creek/build.zig.zon.nix
index 557d54ac178c..eecf3a107eca 100644
--- a/pkgs/by-name/cr/creek/build.zig.zon.nix
+++ b/pkgs/by-name/cr/creek/build.zig.zon.nix
@@ -8,10 +8,10 @@
 
 linkFarm "zig-packages" [
   {
-    name = "fcft-2.0.0-zcx6C5EaAADIEaQzDg5D4UvFFMjSEwDE38vdE9xObeN9";
+    name = "fcft-3.0.0-zcx6CxQfAAAOlHFehXv7HwRPcuo7StCjZAtapZbSB6fq";
     path = fetchzip {
-      url = "https://git.sr.ht/~novakane/zig-fcft/archive/v2.0.0.tar.gz";
-      hash = "sha256-qDEtiZNSkzN8jUSnZP/itqh8rMf+lakJy4xMB0I8sxQ=";
+      url = "https://git.sr.ht/~novakane/zig-fcft/archive/v3.0.0.tar.gz";
+      hash = "sha256-/sd+lUK/M48Vfqth1z9BJp/dJ/SMahoCfPqhMJD3lgQ=";
     };
   }
   {
@@ -22,10 +22,10 @@ linkFarm "zig-packages" [
     };
   }
   {
-    name = "wayland-0.3.0-lQa1kjPIAQDmhGYpY-zxiRzQJFHQ2VqhJkQLbKKdt5wl";
+    name = "wayland-0.6.0-dev-lQa1krD8AQBlMqwuhAMJjPQKXvpRByZBxxqMVAZ7yzbG";
     path = fetchzip {
-      url = "https://codeberg.org/ifreund/zig-wayland/archive/v0.3.0.tar.gz";
-      hash = "sha256-ydEavD9z20wRwn9ZVX56ZI2T5i1tnm3LupVxfa30o84=";
+      url = "https://codeberg.org/ifreund/zig-wayland/archive/4a150a04f76f7329e80280661355c04328369d1f.tar.gz";
+      hash = "sha256-B5nA05xYm6iRDDRFC2KUbhBCtjwmApka+BcDCZRssfw=";
     };
   }
 ]
diff --git a/pkgs/by-name/cr/creek/package.nix b/pkgs/by-name/cr/creek/package.nix
index 13f51ec04587..f58bd0ff81ee 100644
--- a/pkgs/by-name/cr/creek/package.nix
+++ b/pkgs/by-name/cr/creek/package.nix
@@ -1,7 +1,7 @@
 {
   callPackage,
   lib,
-  zig_0_14,
+  zig_0_16,
   stdenv,
   fetchFromGitHub,
   fcft,
@@ -12,19 +12,23 @@
   wayland-protocols,
 }:
 let
-  zig = zig_0_14;
+  zig = zig_0_16;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "creek";
-  version = "0.4.3";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "nmeum";
     repo = "creek";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5TANQt/VWafm6Lj4dYViiK0IMy/chGr/Gzq0S66HZqI=";
+    hash = "sha256-573tuXZLbn/A/IQGbu26Tw3jShpahNeeFz5UMz72+WE=";
   };
 
+  patches = [
+    ./0000-consume-status-line-delimiter-and-reset-the-status-buffer.patch
+  ];
+
   depsBuildBuild = [ pkg-config ];
 
   nativeBuildInputs = [
