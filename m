From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cage: fix crash at startup with kodi
Date: Fri, 02 Jan 2026 09:38:30 +0000
Message-ID: <476186.patch.2226a3d8b26e@nixpkgs.nixlore.dev>
In-Reply-To: <476186@nixpkgs.nixlore.dev>
References: <476186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476186/commits/2226a3d8b26e5ffed462d30cc3e651b14cbb5bf2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a119aca3aeba7375841ef9de8f3853412a4c9bd0)
---
 pkgs/by-name/ca/cage/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ca/cage/package.nix b/pkgs/by-name/ca/cage/package.nix
index a113607dbd5e..0d7e15158985 100644
--- a/pkgs/by-name/ca/cage/package.nix
+++ b/pkgs/by-name/ca/cage/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -31,6 +32,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-P9MhIl2YIE2hwT5Yr0Cpes5S12evb0aj9oOPLeehkw0=";
   };
 
+  patches = [
+    # backport of https://github.com/cage-kiosk/cage/pull/461
+    # to fix https://github.com/cage-kiosk/cage/issues/456
+    # remove on next release
+    (fetchpatch {
+      url = "https://github.com/cage-kiosk/cage/commit/832e88b0c964a324bb09c7af02ed0650b73dfb9b.patch";
+      hash = "sha256-8dyJL46xXGkw3pF9uskX8H72s0hUO1BhU2UMaoEwz4U=";
+    })
+  ];
+
   depsBuildBuild = [
     pkg-config
   ];
