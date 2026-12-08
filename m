From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpv-unwrapped: ensure the build respects deployment target
Date: Tue, 08 Dec 2026 15:45:11 +0000
Message-ID: <599387.patch.868424c1ae79@nixpkgs.nixlore.dev>
In-Reply-To: <599387@nixpkgs.nixlore.dev>
References: <599387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599387/commits/868424c1ae79374b76dce94a384938ddb86a5261
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (Claude Opus 5.5)
(cherry picked from commit c73ddad3bdc1dc46ca104715e46d5d68aa1679bb)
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
