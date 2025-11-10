From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.52.0 -> 0.52.1
Date: Mon, 10 Nov 2025 07:56:58 +0000
Message-ID: <460279.patch.75f2358f899d@nixpkgs.nixlore.dev>
In-Reply-To: <460279@nixpkgs.nixlore.dev>
References: <460279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460279/commits/75f2358f899df267cf82b1bb71f4892389a637f1
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix | 19 ++-----------------
 2 files changed, 7 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index 4b6bf834beda..e95c789633a6 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "main",
-  "commit_hash": "f56ec180d3a03a5aa978391249ff8f40f949fb73",
-  "commit_message": "version: bump to 0.52.0",
-  "date": "2025-11-07",
-  "tag": "v0.52.0"
+  "branch": "v0.52.1-b",
+  "commit_hash": "967c3c7404d4fa00234e29c70df3e263386d2597",
+  "commit_message": "version: bump to 0.52.1",
+  "date": "2025-11-09",
+  "tag": "v0.52.1"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 902d2877d877..ea7641639e2d 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   stdenvAdapters,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
   makeWrapper,
   cmake,
@@ -92,30 +91,16 @@ assert assertMsg (
 
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.52.0";
+  version = "0.52.1";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5jYD01l95U/HTfZMAccAvhSnrWgHIRWEjLi9R4wPIVI=";
+    hash = "sha256-Lr8kwriXtUxjYsi1sGRMIR2LZilgrxYQA1TTmbpSJ+g=";
   };
 
-  patches = [
-    # NOTE: this is required to make plugins compile. should be removed with the next release.
-    (fetchpatch {
-      url = "https://github.com/hyprwm/Hyprland/commit/522edc87126a48f3ce4891747b6a92a22385b1e7.patch";
-      hash = "sha256-0BAlAVW5isa8gd833PjZdqO/uEpDqdTlu0iZbLP4U9s=";
-    })
-
-    # NOTE: fixes regression for layer-shell-qt. should be removed with the next release.
-    (fetchpatch {
-      url = "https://github.com/hyprwm/Hyprland/commit/0bd11d5eb941b8038f0723135768d84aa5512b4a.patch";
-      hash = "sha256-yY5OsihAzm5cVLg8smGc4i/RIimUDwuZ1RUGqOlfV+Q=";
-    })
-  ];
-
   postPatch = ''
     # Fix hardcoded paths to /usr installation
     sed -i "s#/usr#$out#" src/render/OpenGL.cpp
