From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v4l2-relayd: 0.1.5 -> 0.2.0
Date: Fri, 22 May 2026 22:20:38 +0000
Message-ID: <523174.patch.9f24a2c319f8@nixpkgs.nixlore.dev>
In-Reply-To: <523174@nixpkgs.nixlore.dev>
References: <523174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523174/commits/9f24a2c319f8fe5e5bcfeb403e5afebdd7664540
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v4/v4l2-relayd/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/v4/v4l2-relayd/package.nix b/pkgs/by-name/v4/v4l2-relayd/package.nix
index b74a90c2e2a4..0f9bc0da59e4 100644
--- a/pkgs/by-name/v4/v4l2-relayd/package.nix
+++ b/pkgs/by-name/v4/v4l2-relayd/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromGitLab,
   autoreconfHook,
   glib,
   gst_all_1,
@@ -12,12 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "v4l2-relayd";
-  version = "0.1.5";
+  version = "0.2.0";
 
-  src = fetchgit {
-    url = "https://git.launchpad.net/v4l2-relayd";
+  src = fetchFromGitLab {
+    owner = "vicamo";
+    repo = "v4l2-relayd";
     tag = "upstream/${finalAttrs.version}";
-    hash = "sha256-D+OWkny+TYNJt08X+nl7EYs5tp51vjvig/vuID6lkmg=";
+    hash = "sha256-kgCVuUvgS7yXEh7DRcZUI0gfuHKwLgUS+FDxR8u//U0=";
   };
 
   nativeBuildInputs = [
@@ -42,9 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Streaming relay for v4l2loopback using GStreamer";
     mainProgram = "v4l2-relayd";
-    homepage = "https://git.launchpad.net/v4l2-relayd";
+    homepage = "https://gitlab.com/vicamo/v4l2-relayd";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ betaboon ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
