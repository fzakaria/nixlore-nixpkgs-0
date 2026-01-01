From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cage: fix crash at startup with kodi
Date: Thu, 01 Jan 2026 15:29:20 +0000
Message-ID: <475920.patch.a119aca3aeba@nixpkgs.nixlore.dev>
In-Reply-To: <475920@nixpkgs.nixlore.dev>
References: <475920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475920/commits/a119aca3aeba7375841ef9de8f3853412a4c9bd0
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
