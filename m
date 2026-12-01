From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] zim: set GDK_BACKEND=broadway, unbreak on darwin
Date: Tue, 01 Dec 2026 08:58:21 +0000
Message-ID: <596021.patch.0a6edc120f79@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021/commits/0a6edc120f79396f61dd112f4e41a9aed0fde93c
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/zi/zim/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zim/package.nix b/pkgs/by-name/zi/zim/package.nix
index 273b84e555e8..6332a2be985f 100644
--- a/pkgs/by-name/zi/zim/package.nix
+++ b/pkgs/by-name/zi/zim/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchurl,
   python3Packages,
   gtk3,
@@ -38,6 +37,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = with python3Packages; [ setuptools ];
 
+  # Avoid initializing AppKit/Quartz when importing Gtk in sandbox
+  env.GDK_BACKEND = "broadway";
+
   dependencies = with python3Packages; [
     pyxdg
     pygobject3
@@ -90,6 +92,5 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ pSub ];
     mainProgram = "zim";
-    broken = stdenv.hostPlatform.isDarwin; # https://github.com/NixOS/nixpkgs/pull/52658#issuecomment-449565790
   };
 })
