From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quantframe: fix build
Date: Tue, 10 Nov 2026 16:35:10 +0000
Message-ID: <586234.patch.d50b585952dd@nixpkgs.nixlore.dev>
In-Reply-To: <586234@nixpkgs.nixlore.dev>
References: <586234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586234/commits/d50b585952dddd10ebb8c2e50446c279c1b9c54c
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link against system SQLite.
---
 pkgs/by-name/qu/quantframe/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qu/quantframe/package.nix b/pkgs/by-name/qu/quantframe/package.nix
index 864893db3275..bd17ace34297 100644
--- a/pkgs/by-name/qu/quantframe/package.nix
+++ b/pkgs/by-name/qu/quantframe/package.nix
@@ -17,6 +17,7 @@
   gtk3,
   gst_all_1,
   nix-update-script,
+  sqlite,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "quantframe";
@@ -74,6 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
+    sqlite
   ];
 
   cargoRoot = "src-tauri";
