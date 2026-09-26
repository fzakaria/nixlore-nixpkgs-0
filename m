From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xreader: Apply patch for CVE-2026-19772
Date: Sat, 26 Sep 2026 02:40:21 +0000
Message-ID: <567040.patch.124f86d2fb0c@nixpkgs.nixlore.dev>
In-Reply-To: <567040@nixpkgs.nixlore.dev>
References: <567040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567040/commits/124f86d2fb0c3d94017468a716708410948488f0
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: 4.6.6 contains feature removal.
---
 pkgs/by-name/xr/xreader/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/xr/xreader/package.nix b/pkgs/by-name/xr/xreader/package.nix
index fdcde558a6fa..ed8c8cc3fbf1 100644
--- a/pkgs/by-name/xr/xreader/package.nix
+++ b/pkgs/by-name/xr/xreader/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   glib,
   gobject-introspection,
   intltool,
@@ -46,6 +47,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wycQmScxuSlo6Ln6piSBF7kmzvi6FnTm/ES/Ds+/h8I=";
   };
 
+  patches = [
+    # ev-poppler.cc: Only read a link destination for GOTO_DEST
+    # Fixes CVE-2026-19772
+    (fetchpatch {
+      url = "https://github.com/linuxmint/xreader/commit/28ee72cc2779a3716b7d00da1aa87da992648d24.patch";
+      hash = "sha256-pd0kyfwsph+H9lii7CfndETsKTYSWyYw2tb9bMOHRX8=";
+    })
+  ];
+
   nativeBuildInputs = [
     shared-mime-info
     wrapGAppsHook3
