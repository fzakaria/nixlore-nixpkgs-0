From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mango: 0.14.4 -> 0.15.5
Date: Thu, 09 Jul 2026 12:27:02 +0000
Message-ID: <539969.patch.dac7d1b4705e@nixpkgs.nixlore.dev>
In-Reply-To: <539969@nixpkgs.nixlore.dev>
References: <539969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539969/commits/dac7d1b4705ea242bfb9e674e0fedf53ca35f41a
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index 775bf111216a..cf7b26258152 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -1,10 +1,11 @@
 {
   cjson,
   lib,
-  libx11,
+  libdrm,
   libinput,
   libxcb,
   libxkbcommon,
+  pango,
   pcre2,
   pixman,
   pkg-config,
@@ -18,21 +19,21 @@
   enableXWayland ? true,
   meson,
   ninja,
-  scenefx,
-  wlroots_0_19,
+  scenefx_0_5,
+  wlroots_0_20,
   libGL,
 }:
 stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
   pname = "mango";
-  version = "0.14.4";
+  version = "0.15.5";
 
   src = fetchFromGitHub {
     owner = "mangowm";
     repo = "mango";
     tag = finalAttrs.version;
-    hash = "sha256-WfQNALT+8ZbjZG2co1tz2dZZZw1tcU5ynuFe+vVMbV0=";
+    hash = "sha256-dg2cRIOPqjW/Q+5NLS8OWfIyVsRoGZT1Dji8SSVnpmE=";
   };
 
   nativeBuildInputs = [
@@ -44,19 +45,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cjson
+    libdrm
     libinput
-    libxcb
     libxkbcommon
+    pango
     pcre2
     pixman
     wayland
     wayland-protocols
-    wlroots_0_19
-    scenefx
+    wlroots_0_20
+    scenefx_0_5
     libGL
   ]
   ++ lib.optionals enableXWayland [
-    libx11
+    libxcb
     libxcb-wm
     xwayland
   ];
