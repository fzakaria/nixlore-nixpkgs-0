From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggh: 0.14.0 -> 0.15.0
Date: Mon, 24 Aug 2026 06:35:30 +0000
Message-ID: <555965.patch.8415d29050af@nixpkgs.nixlore.dev>
In-Reply-To: <555965@nixpkgs.nixlore.dev>
References: <555965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555965/commits/8415d29050aff4ed44bc7c9eef5ff5fdf6b08484
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `preCheck` to add TMP Home dir for needed for existing test
---
 pkgs/by-name/gg/ggh/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gg/ggh/package.nix b/pkgs/by-name/gg/ggh/package.nix
index ecd85026f9ff..425234cb679e 100644
--- a/pkgs/by-name/gg/ggh/package.nix
+++ b/pkgs/by-name/gg/ggh/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ggh";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "byawitz";
     repo = "ggh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-itNx/AcLUQCH99ZCOXiXPWNg3mx+UhHepidqmzPY8Oc=";
+    hash = "sha256-IjiRz6ierqqjRZB4XBQYwohasx7ByAs7aPt1i2Tv5Eo=";
   };
 
-  vendorHash = "sha256-WPPjpxCD3WA3E7lx5+DPvG31p8djera5xRn980eaJT8=";
+  vendorHash = "sha256-TVe6Yd3dOmrrcTIEGWnXRG+nCAyE/ygCv/M23ZXXzB4=";
 
   ldflags = [
     "-s"
@@ -24,6 +24,11 @@ buildGoModule (finalAttrs: {
     "-X main.version=v${finalAttrs.version}"
   ];
 
+  # Test requires a HOME dir
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
