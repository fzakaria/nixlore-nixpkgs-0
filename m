From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] river-classic: 0.3.11 -> 0.3.12
Date: Sat, 30 Aug 2025 22:20:09 +0000
Message-ID: <438738.patch.3be906610769@nixpkgs.nixlore.dev>
In-Reply-To: <438738@nixpkgs.nixlore.dev>
References: <438738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438738/commits/3be90661076929a7496d9c3e4cf4c754510ed390
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-classic/build.zig.zon.nix | 12 ++++++------
 pkgs/by-name/ri/river-classic/package.nix       | 13 +++++++++----
 2 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ri/river-classic/build.zig.zon.nix b/pkgs/by-name/ri/river-classic/build.zig.zon.nix
index ce38b2c91f01..f4a5ffb891f9 100644
--- a/pkgs/by-name/ri/river-classic/build.zig.zon.nix
+++ b/pkgs/by-name/ri/river-classic/build.zig.zon.nix
@@ -15,17 +15,17 @@ linkFarm "zig-packages" [
     };
   }
   {
-    name = "wayland-0.3.0-lQa1kjPIAQDmhGYpY-zxiRzQJFHQ2VqhJkQLbKKdt5wl";
+    name = "wayland-0.4.0-lQa1khbMAQAsLS2eBR7M5lofyEGPIbu2iFDmoz8lPC27";
     path = fetchzip {
-      url = "https://codeberg.org/ifreund/zig-wayland/archive/v0.3.0.tar.gz";
-      hash = "sha256-ydEavD9z20wRwn9ZVX56ZI2T5i1tnm3LupVxfa30o84=";
+      url = "https://codeberg.org/ifreund/zig-wayland/archive/v0.4.0.tar.gz";
+      hash = "sha256-ulIII5iJpM/W/VJB0HcdktEO2eb9T9J0ln2A1Z94dU4=";
     };
   }
   {
-    name = "wlroots-0.19.2-jmOlcsnnAwDFAeOamkUaxyHNhKngH4Ai5rrLSVbqA8LW";
+    name = "wlroots-0.19.3-jmOlcuL_AwBHhLCwpFsXbTizE3q9BugFmGX-XIxqcPMc";
     path = fetchzip {
-      url = "https://codeberg.org/ifreund/zig-wlroots/archive/v0.19.2.tar.gz";
-      hash = "sha256-BMNvnRJdM8qhqtm2Do7l5LdD1INDXD3t0ykPHYwyI6U=";
+      url = "https://codeberg.org/ifreund/zig-wlroots/archive/v0.19.3.tar.gz";
+      hash = "sha256-rw2bafYcXTxMUtWF9ae++h0RjSfuvpCnIHGLrbLfQTQ=";
     };
   }
   {
diff --git a/pkgs/by-name/ri/river-classic/package.nix b/pkgs/by-name/ri/river-classic/package.nix
index c6ec32186d93..584b31d40412 100644
--- a/pkgs/by-name/ri/river-classic/package.nix
+++ b/pkgs/by-name/ri/river-classic/package.nix
@@ -12,19 +12,20 @@
   pkg-config,
   scdoc,
   udev,
+  versionCheckHook,
   wayland,
   wayland-protocols,
   wayland-scanner,
   wlroots_0_19,
   xwayland,
-  zig_0_14,
+  zig_0_15,
   withManpages ? true,
   xwaylandSupport ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "river-classic";
-  version = "0.3.11";
+  version = "0.3.12";
 
   outputs = [ "out" ] ++ lib.optionals withManpages [ "man" ];
 
@@ -32,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "codeberg.org";
     owner = "river";
     repo = "river-classic";
-    hash = "sha256-7LC5nxan9jmjjt29afkps9H/sfhfIqpvBxvCKb0zvNM=";
+    hash = "sha256-ZYJYQINv6aNj8jyPOtMh5kf/HweIweTztWUStbr/9Zc=";
     tag = "v${finalAttrs.version}";
   };
 
@@ -42,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wayland-scanner
     xwayland
-    zig_0_14.hook
+    zig_0_15.hook
   ]
   ++ lib.optional withManpages scdoc;
 
@@ -72,6 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
     install contrib/river.desktop -Dt $out/share/wayland-sessions
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+
   passthru = {
     providedSessions = [ "river" ];
     updateScript = ./update.sh;
