From: "shobu" <shobu13@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpaperd: added support for avif
Date: Mon, 28 Jul 2025 17:53:58 +0000
Message-ID: <429147.patch.ee3ce97e775d@nixpkgs.nixlore.dev>
In-Reply-To: <429147@nixpkgs.nixlore.dev>
References: <429147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429147/commits/ee3ce97e775d8e3abe5f05d38437c6864e205fd7
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added dav1d build requirement and avif cargo feature flag to enable support of .AVIF image files.

references:
https://github.com/danyspin97/wpaperd?tab=readme-ov-file#image-formats-support
https://github.com/image-rs/image/blob/main/README.md#supported-image-formats
---
 pkgs/by-name/wp/wpaperd/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/wp/wpaperd/package.nix b/pkgs/by-name/wp/wpaperd/package.nix
index f2cf041a677b..dcb1f3c4903a 100644
--- a/pkgs/by-name/wp/wpaperd/package.nix
+++ b/pkgs/by-name/wp/wpaperd/package.nix
@@ -6,6 +6,7 @@
   libxkbcommon,
   wayland,
   libGL,
+  dav1d,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,6 +30,11 @@ rustPlatform.buildRustPackage rec {
     wayland
     libGL
     libxkbcommon
+    dav1d
+  ];
+
+  buildFeatures = [
+    "avif"
   ];
 
   meta = with lib; {
