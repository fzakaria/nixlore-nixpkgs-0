From: "iljasrb" <173992839+iljasrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mango: 0.14.4 -> 0.15.2
Date: Fri, 17 Jul 2026 13:37:37 +0000
Message-ID: <542954.patch.98dba9d3f0ea@nixpkgs.nixlore.dev>
In-Reply-To: <542954@nixpkgs.nixlore.dev>
References: <542954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542954/commits/98dba9d3f0eaceb00326f6fdb1e96e22dbcccdf5
X-GitHub-Login: iljasrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index 775bf111216a..75eac2fe99ae 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -1,10 +1,12 @@
 {
   cjson,
   lib,
+  libdrm,
   libx11,
   libinput,
   libxcb,
   libxkbcommon,
+  pango,
   pcre2,
   pixman,
   pkg-config,
@@ -19,20 +21,20 @@
   meson,
   ninja,
   scenefx,
-  wlroots_0_19,
+  wlroots_0_20,
   libGL,
 }:
 stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
   pname = "mango";
-  version = "0.14.4";
+  version = "0.15.2";
 
   src = fetchFromGitHub {
     owner = "mangowm";
     repo = "mango";
     tag = finalAttrs.version;
-    hash = "sha256-WfQNALT+8ZbjZG2co1tz2dZZZw1tcU5ynuFe+vVMbV0=";
+    hash = "sha256-yYYtJZBUWdZmMQ1knD/avgjJr80G3Tz8zKMMYfxXR7E=";
   };
 
   nativeBuildInputs = [
@@ -47,13 +49,15 @@ stdenv.mkDerivation (finalAttrs: {
     libinput
     libxcb
     libxkbcommon
+    pango
     pcre2
     pixman
     wayland
     wayland-protocols
-    wlroots_0_19
+    wlroots_0_20
     scenefx
     libGL
+    libdrm
   ]
   ++ lib.optionals enableXWayland [
     libx11
