From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] weston: 15.0.0 -> 15.0.1
Date: Fri, 12 Jun 2026 21:13:34 +0000
Message-ID: <531152.patch.2e7b76815c5f@nixpkgs.nixlore.dev>
In-Reply-To: <531152@nixpkgs.nixlore.dev>
References: <531152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531152/commits/2e7b76815c5f2a552a02ffe0aa6480490b521a1c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/wayland/weston/-/compare/15.0.0...15.0.1
(cherry picked from commit 09d3dec8cb42950e46f6543f07205097325165c7)
---
 pkgs/by-name/we/weston/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/we/weston/package.nix b/pkgs/by-name/we/weston/package.nix
index 0a552ce1b95c..921656aae6ca 100644
--- a/pkgs/by-name/we/weston/package.nix
+++ b/pkgs/by-name/we/weston/package.nix
@@ -56,22 +56,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "weston";
-  version = "15.0.0";
+  version = "15.0.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "wayland";
     repo = "weston";
     rev = finalAttrs.version;
-    hash = "sha256-7FbQkXazsf6FkkNbE+Q6ilKACFa/CoOL2Q1oXHuaVX8=";
+    hash = "sha256-c6h8GQt1S3t2+K+8A4ncxBtWLtaV61EABdYA55o9i4o=";
   };
 
-  # Backport for https://gitlab.freedesktop.org/wayland/weston/-/issues/1100
   patches = [
+    # backend-vnc, gitlab-ci: Update to Neat VNC 1.0.0, aml 1.0.0
+    # https://gitlab.freedesktop.org/wayland/weston/-/merge_requests/2064
     (fetchpatch {
-      name = "weston-upstream-assertion-fix.patch";
-      url = "https://gitlab.freedesktop.org/wayland/weston/-/merge_requests/1993.patch";
-      hash = "sha256-705GIM7drTzv0N5Hk5dO18LWBnhhi1VoX8sfITHRYc4=";
+      url = "https://gitlab.freedesktop.org/wayland/weston/-/commit/8a1c91e771312d1e0d0cd92495ef717402784dae.patch";
+      hash = "sha256-9eBONM7OfzHhCuT8Wnq534KS51q2VtUyOOLjYHohEds=";
+      excludes = [ ".gitlab-ci.yml" ];
     })
   ];
 
