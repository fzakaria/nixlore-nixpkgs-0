From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zathuraPkgs.zathura_core: backport fix for #795
Date: Wed, 07 Jan 2026 14:18:59 +0000
Message-ID: <477748.patch.6e132cd858c6@nixpkgs.nixlore.dev>
In-Reply-To: <477748@nixpkgs.nixlore.dev>
References: <477748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477748/commits/6e132cd858c638fa6c41e82ff898ca0c2425839c
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/pwmt/zathura/issues/795

Not-cherry-picked-because: package has been updated in master.
---
 pkgs/applications/misc/zathura/core/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 8ff6cef784f7..1eeca5e790e8 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -28,6 +28,7 @@
   librsvg,
   gtk-mac-integration,
   webp-pixbuf-loader,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,6 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "landlock" stdenv.hostPlatform.isLinux)
   ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/pwmt/zathura/commit/8e5f1580c3baa629da56cfa42cb2b1c5d0d4ce9d.patch";
+      hash = "sha256-p1Cvszs+9O0qU+FKtgG4YGxf1W0S4nCpjd0MN5TF+pA=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
