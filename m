From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariokart64recomp: 0.9.1-unstable-2025-10-02 -> 0.9.1-unstable-2025-10-15, fix fetching src
Date: Tue, 23 Dec 2025 13:52:17 +0000
Message-ID: <473584.patch.86903b8d49f6@nixpkgs.nixlore.dev>
In-Reply-To: <473584@nixpkgs.nixlore.dev>
References: <473584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473584/commits/86903b8d49f670db48a40487c876ad92c82aa6e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e63ed873a81906a187ce53a5a6b490f698943e6)
---
 pkgs/by-name/ma/mariokart64recomp/package.nix | 31 +++++++++----------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ma/mariokart64recomp/package.nix b/pkgs/by-name/ma/mariokart64recomp/package.nix
index a692e9e3b3e4..cbfd0a7e7772 100644
--- a/pkgs/by-name/ma/mariokart64recomp/package.nix
+++ b/pkgs/by-name/ma/mariokart64recomp/package.nix
@@ -14,11 +14,9 @@
   SDL2,
   gtk3,
   vulkan-loader,
-  graphicsmagick,
   makeDesktopItem,
   n64recomp,
   directx-shader-compiler,
-  sdl_gamecontrollerdb,
   forceX11 ? false,
 }:
 
@@ -44,21 +42,20 @@ in
 
 llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
   pname = "mariokart64recomp";
-  version = "0.9.1-unstable-2025-10-02";
-
-  src =
-    (fetchFromGitHub {
-      owner = "sonicdcer";
-      repo = "MarioKart64Recomp";
-      rev = "6f5791b3f4eae60bd341502b7af71372a9d531a9";
-      hash = "sha256-qVAXFUJYR4Q7WfbuY0h7ZhvIsgkfpD5W0eo5mUv4TEg=";
-      fetchSubmodules = true;
-    }).overrideAttrs
-      (_: {
-        GIT_CONFIG_COUNT = 1;
-        GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
-        GIT_CONFIG_VALUE_0 = "git@github.com:";
-      });
+  version = "0.9.1-unstable-2025-10-15";
+
+  src = fetchFromGitHub {
+    owner = "sonicdcer";
+    repo = "MarioKart64Recomp";
+    rev = "f019c3906d47cddbc8bcbea744948b9f4825f54d";
+    hash = "sha256-lMN7FY9EvFbHEc3bLiTWP9LS15syo7dANxeFOpS4YaA=";
+    preFetch = ''
+      export GIT_CONFIG_COUNT=1
+      export GIT_CONFIG_KEY_0=url.https://github.com/.insteadOf
+      export GIT_CONFIG_VALUE_0=git@github.com:
+    '';
+    fetchSubmodules = true;
+  };
 
   strictDeps = true;
 
