From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] _2bwm: move arguments out of top-level
Date: Thu, 02 Jul 2026 13:57:23 +0000
Message-ID: <537812.patch.15cfbf1e8121@nixpkgs.nixlore.dev>
In-Reply-To: <537812@nixpkgs.nixlore.dev>
References: <537812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537812/commits/15cfbf1e8121bc61bb1e618d6afb69e9cd3ec6ef
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini Pro 3.5
---
 pkgs/applications/window-managers/2bwm/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix                    | 4 +---
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/window-managers/2bwm/default.nix b/pkgs/applications/window-managers/2bwm/default.nix
index cedbe5710a8c..026316076cc7 100644
--- a/pkgs/applications/window-managers/2bwm/default.nix
+++ b/pkgs/applications/window-managers/2bwm/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  patches,
+  config,
   libxcb,
   libxcb-keysyms,
   libxcb-wm,
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
     sha256 = "1xwib612ahv4rg9yl5injck89dlpyp5475xqgag0ydfd0r4sfld7";
   };
 
-  # Allow users set their own list of patches
-  inherit patches;
+  # Allow users to set their own list of patches
+  patches = config."2bwm".patches or [ ];
 
   env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6d75db5486c..df0908f2dbac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8194,9 +8194,7 @@ with pkgs;
 
   ### APPLICATIONS
 
-  _2bwm = callPackage ../applications/window-managers/2bwm {
-    patches = config."2bwm".patches or [ ];
-  };
+  _2bwm = callPackage ../applications/window-managers/2bwm { };
 
   inherit (callPackage ../applications/office/activitywatch { })
     aw-qt
