From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybox: 0.2.2 -> 0.2.2-unstable-2026-01-03
Date: Sat, 07 Feb 2026 05:35:39 +0000
Message-ID: <487849.patch.0c47ed8c63ba@nixpkgs.nixlore.dev>
In-Reply-To: <487849@nixpkgs.nixlore.dev>
References: <487849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487849/commits/0c47ed8c63bae242d8850e9018729d48c8ff6af5
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waybox/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/waybox/package.nix b/pkgs/by-name/wa/waybox/package.nix
index 96d0c94a3961..ed2f046ad88b 100644
--- a/pkgs/by-name/wa/waybox/package.nix
+++ b/pkgs/by-name/wa/waybox/package.nix
@@ -17,20 +17,24 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  wlroots_0_17,
+  wlroots_0_19,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "waybox";
-  version = "0.2.2";
+  version = "0.2.2-unstable-2026-01-03"; # To remove dependency on wlroots_0_17, switch to stable in next release
 
   src = fetchFromGitHub {
     owner = "wizbright";
     repo = "waybox";
-    rev = finalAttrs.version;
-    hash = "sha256-hAXS9laDfigWR2pfNmdPiOeez3NpTIuKHnpeQyYa9IQ=";
+    rev = "044ce8f7c05720a319984eb569ee713923637940";
+    hash = "sha256-xrjOZzexQSPTKsQstMa0/UYX5A70N5zkO3NIBDnEy68=";
   };
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     cmake
     meson
@@ -50,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     udev
     wayland
     wayland-protocols
-    wlroots_0_17
+    wlroots_0_19
   ];
 
   strictDeps = true;
