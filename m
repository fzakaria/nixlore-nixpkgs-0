From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpv-unwrapped: ensure the build respects deployment target
Date: Mon, 30 Nov 2026 08:05:13 +0000
Message-ID: <595455.patch.c73ddad3bdc1@nixpkgs.nixlore.dev>
In-Reply-To: <595455@nixpkgs.nixlore.dev>
References: <595455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595455/commits/c73ddad3bdc1dc46ca104715e46d5d68aa1679bb
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (Claude Opus 5.5)
---
 pkgs/by-name/mp/mpv-unwrapped/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index be1b21676f77..3f1a1a0074e7 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -145,6 +145,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "sdl2-video" sdl2Support)
   ];
 
+  # Without `-target`, `swiftc` targets the build machine's version of macOS instead of the deployment target
+  preConfigure =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mesonFlagsArray+=("-Dswift-flags=-target ${stdenv.hostPlatform.swift.triple}")
+      ''
+    else
+      null;
+
   mesonAutoFeatures = "auto";
 
   nativeBuildInputs = [
