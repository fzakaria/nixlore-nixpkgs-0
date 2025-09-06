From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] perfect_dark: un-vendor gzip
Date: Sat, 06 Sep 2025 17:28:23 +0000
Message-ID: <440718.patch.9f54dda83a8e@nixpkgs.nixlore.dev>
In-Reply-To: <440718@nixpkgs.nixlore.dev>
References: <440718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440718/commits/9f54dda83a8ea28e5bf674f30cb1e32db5d93c20
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfect_dark/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index dd8e61090bf6..44005b8e02d2 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -27,7 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fgsfdsfgs";
     repo = "perfect_dark";
     rev = "bb4fcffeb5dc382fce4c609897a2e82590d7d709";
-    hash = "sha256-XLmAjwEzz4fPpHuk3IBmhhDfiuudwMTnYgVe6Wcfdsg=";
+    hash = "sha256-naWE+oWgvrd4CSoBm6W4em60baTWn4uSnKbWh8WKPDM=";
+
+    postFetch = ''
+      pushd $out
+      rm tools/gzip
+      rm -r tools/mkrom
+      popd
+    '';
   };
 
   enableParallelBuilding = true;
@@ -113,8 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [
       # perfect_dark, khrplatform.h, port/fast3d
       mit
-      # Vendored source code and binaries of 'gzip'.
-      gpl3Plus
       # Derivative work of "Perfect Dark" © 2000 Rare Ltd.
       unfree
     ];
