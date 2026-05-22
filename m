From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] astal.source: 0-unstable-2025-11-26 -> 0-unstable-2026-05-22
Date: Fri, 22 May 2026 19:10:49 +0000
Message-ID: <523120.patch.87003f3a8063@nixpkgs.nixlore.dev>
In-Reply-To: <523120@nixpkgs.nixlore.dev>
References: <523120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523120/commits/87003f3a80631ee364c2ce8367e2969e0dc2d24d
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/default.nix            | 3 +++
 pkgs/development/libraries/astal/modules/brightness.nix | 9 +++++++++
 pkgs/development/libraries/astal/modules/notifd.nix     | 2 ++
 pkgs/development/libraries/astal/modules/quarrel.nix    | 5 +++++
 pkgs/development/libraries/astal/modules/river.nix      | 3 +++
 pkgs/development/libraries/astal/modules/wl.nix         | 9 +++++++++
 pkgs/development/libraries/astal/source.nix             | 6 +++---
 7 files changed, 34 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/astal/modules/brightness.nix
 create mode 100644 pkgs/development/libraries/astal/modules/quarrel.nix
 create mode 100644 pkgs/development/libraries/astal/modules/wl.nix

diff --git a/pkgs/development/libraries/astal/default.nix b/pkgs/development/libraries/astal/default.nix
index 227ceb161438..208c9b6f68ec 100644
--- a/pkgs/development/libraries/astal/default.nix
+++ b/pkgs/development/libraries/astal/default.nix
@@ -9,6 +9,7 @@ self: {
   auth = self.callPackage ./modules/auth.nix { };
   battery = self.callPackage ./modules/battery.nix { };
   bluetooth = self.callPackage ./modules/bluetooth.nix { };
+  brightness = self.callPackage ./modules/brightness.nix { };
   cava = self.callPackage ./modules/cava.nix { };
   gjs = self.callPackage ./modules/gjs.nix { };
   greet = self.callPackage ./modules/greet.nix { };
@@ -18,7 +19,9 @@ self: {
   network = self.callPackage ./modules/network.nix { };
   notifd = self.callPackage ./modules/notifd.nix { };
   powerprofiles = self.callPackage ./modules/powerprofiles.nix { };
+  quarrel = self.callPackage ./modules/quarrel.nix { };
   river = self.callPackage ./modules/river.nix { };
   tray = self.callPackage ./modules/tray.nix { };
   wireplumber = self.callPackage ./modules/wireplumber.nix { inherit wireplumber; };
+  wl = self.callPackage ./modules/wl.nix { };
 }
diff --git a/pkgs/development/libraries/astal/modules/brightness.nix b/pkgs/development/libraries/astal/modules/brightness.nix
new file mode 100644
index 000000000000..28a189ceec42
--- /dev/null
+++ b/pkgs/development/libraries/astal/modules/brightness.nix
@@ -0,0 +1,9 @@
+{
+  buildAstalModule,
+  json-glib,
+}:
+buildAstalModule {
+  name = "brightness";
+  buildInputs = [ json-glib ];
+  meta.description = "Astal module for brightness devices";
+}
diff --git a/pkgs/development/libraries/astal/modules/notifd.nix b/pkgs/development/libraries/astal/modules/notifd.nix
index a40e5c54091d..d64ecd38b1d6 100644
--- a/pkgs/development/libraries/astal/modules/notifd.nix
+++ b/pkgs/development/libraries/astal/modules/notifd.nix
@@ -2,12 +2,14 @@
   buildAstalModule,
   json-glib,
   gdk-pixbuf,
+  quarrel,
 }:
 buildAstalModule {
   name = "notifd";
   buildInputs = [
     json-glib
     gdk-pixbuf
+    quarrel
   ];
   meta.description = "Astal module for notification daemon";
 }
diff --git a/pkgs/development/libraries/astal/modules/quarrel.nix b/pkgs/development/libraries/astal/modules/quarrel.nix
new file mode 100644
index 000000000000..ee96c6de22fb
--- /dev/null
+++ b/pkgs/development/libraries/astal/modules/quarrel.nix
@@ -0,0 +1,5 @@
+{ buildAstalModule }:
+buildAstalModule {
+  name = "quarrel";
+  meta.description = "Astal module for command line argument parsing";
+}
diff --git a/pkgs/development/libraries/astal/modules/river.nix b/pkgs/development/libraries/astal/modules/river.nix
index bed2492189fe..cdbc3e6fe513 100644
--- a/pkgs/development/libraries/astal/modules/river.nix
+++ b/pkgs/development/libraries/astal/modules/river.nix
@@ -3,6 +3,9 @@ buildAstalModule {
   name = "river";
   buildInputs = [ json-glib ];
   meta.description = "Astal module for River using IPC";
+  # needs https://codeberg.org/kotontrion/wl-vapi-gen,
+  # which has 11 commits and needs to be packaged
+  meta.broken = true;
 
   postUnpack = ''
     rm -rf $sourceRoot/subprojects
diff --git a/pkgs/development/libraries/astal/modules/wl.nix b/pkgs/development/libraries/astal/modules/wl.nix
new file mode 100644
index 000000000000..699e92e5f392
--- /dev/null
+++ b/pkgs/development/libraries/astal/modules/wl.nix
@@ -0,0 +1,9 @@
+{ buildAstalModule }:
+buildAstalModule {
+  name = "wl";
+  buildInputs = [ ];
+  meta.description = "Central wayland connection manager";
+  # needs https://codeberg.org/kotontrion/wl-vapi-gen,
+  # which has 11 commits and needs to be packaged
+  meta.broken = true;
+}
diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
index ecd718b786a5..a0b1cb987296 100644
--- a/pkgs/development/libraries/astal/source.nix
+++ b/pkgs/development/libraries/astal/source.nix
@@ -7,15 +7,15 @@ let
   originalDrv = fetchFromGitHub {
     owner = "Aylur";
     repo = "astal";
-    rev = "7d1fac8a4b2a14954843a978d2ddde86168c75ef";
-    hash = "sha256-Jh4VtPcK2Ov+RTcV9FtyQRsxiJmXFQGfqX6jjM7/mgc=";
+    rev = "d8738f97ed01f4d87f668df35fa7bbad795c9e49";
+    hash = "sha256-lsLyO08Gv9eLvUYd6I+UUuZeT4w5M1vU/ulo5QICoNo=";
   };
 in
 originalDrv.overrideAttrs (
   final: prev: {
     name = "${final.pname}-${final.version}"; # fetchFromGitHub already defines name
     pname = "astal-source";
-    version = "0-unstable-2025-11-26";
+    version = "0-unstable-2026-05-22";
 
     meta = prev.meta // {
       description = "Building blocks for creating custom desktop shells (source)";
