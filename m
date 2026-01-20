From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: add upstream patch to fix build
Date: Tue, 20 Jan 2026 02:50:43 +0000
Message-ID: <481838.patch.da4e1748abed@nixpkgs.nixlore.dev>
In-Reply-To: <481838@nixpkgs.nixlore.dev>
References: <481838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481838/commits/da4e1748abed0458380f905faabb55b636f7e796
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index d1529a52d775..b21ae3137c71 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -15,6 +15,7 @@
   nix-update-script,
   ffmpegSupport ? true,
   versionCheckHook,
+  fetchpatch2,
 }:
 
 buildGoModule (finalAttrs: {
@@ -62,6 +63,12 @@ buildGoModule (finalAttrs: {
 
   CGO_CFLAGS = lib.optionals stdenv.cc.isGNU [ "-Wno-return-local-addr" ];
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/navidrome/navidrome/commit/84bf4fac04f55c01a6af324c4145b508c932236b.patch";
+      hash = "sha256-AStdd0wP7+3J2eyjEbXqoA3tJNfOLiZRoNFFyiJw1Fc=";
+    })
+  ];
   postPatch = ''
     patchShebangs ui/bin/update-workbox.sh
   '';
