From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: fix build failure with Qt 6.10
Date: Thu, 23 Oct 2025 03:11:39 +0000
Message-ID: <454758.patch.2f9a730105bb@nixpkgs.nixlore.dev>
In-Reply-To: <454758@nixpkgs.nixlore.dev>
References: <454758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454758/commits/2f9a730105bbb835ca2918e9707c86441fb6c712
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index 05adb2aa0ad5..a2cf053288ea 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   wrapGAppsHook3,
   pkg-config,
@@ -77,6 +78,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapGApps = true;
 
+  patches = [
+    # Remove musescore > 4.6.3
+    (fetchpatch2 {
+      url = "https://patch-diff.githubusercontent.com/raw/musescore/MuseScore/pull/30667.patch";
+      hash = "sha256-FY2F3UqxXI5tNmKzMWJDxZ7gbXzxDcQzd8TTi2mGvrU=";
+    })
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-interference-size";
+
   nativeBuildInputs = [
     kdePackages.wrapQtAppsHook
     cmake
