From: "Xaver Wenhart" <git@xavwe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-nerdy: fix plugin output path
Date: Sat, 13 Sep 2025 13:44:59 +0000
Message-ID: <442629.patch.9b4cd2146995@nixpkgs.nixlore.dev>
In-Reply-To: <442629@nixpkgs.nixlore.dev>
References: <442629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442629/commits/9b4cd2146995462f64241aaad8f59a6c06917f8f
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-nerdy/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ro/rofi-nerdy/package.nix b/pkgs/by-name/ro/rofi-nerdy/package.nix
index 34ba2842c133..6c81eccb43e4 100644
--- a/pkgs/by-name/ro/rofi-nerdy/package.nix
+++ b/pkgs/by-name/ro/rofi-nerdy/package.nix
@@ -28,6 +28,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pango
   ];
 
+  postInstall = ''
+    mkdir -p $out/lib/rofi
+    mv $out/lib/librofi_nerdy.so $out/lib/rofi/nerdy.so
+  '';
+
   meta = {
     description = "Nerd font icon selector plugin for rofi";
     homepage = "https://github.com/Rolv-Apneseth/rofi-nerdy";
