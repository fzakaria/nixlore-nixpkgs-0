From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wired: add libxkbcommon to rpath
Date: Thu, 03 Sep 2026 16:39:07 +0000
Message-ID: <559583.patch.254fdc18d17a@nixpkgs.nixlore.dev>
In-Reply-To: <559583@nixpkgs.nixlore.dev>
References: <559583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559583/commits/254fdc18d17a1fc554359ee157135c799c1805d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6699049618a164d488fa26fb28973009a690cab)
---
 pkgs/by-name/wi/wired/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wi/wired/package.nix b/pkgs/by-name/wi/wired/package.nix
index 75eab1ae98d6..2dee76a18a8c 100644
--- a/pkgs/by-name/wi/wired/package.nix
+++ b/pkgs/by-name/wi/wired/package.nix
@@ -6,6 +6,7 @@
   dbus,
   pango,
   cairo,
+  libxkbcommon,
   libxscrnsaver,
   libxrandr,
   libxi,
@@ -46,6 +47,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm444 -t $out/etc/wired wired.ron wired_multilayout.ron
   '';
 
+  preFixup = ''
+    patchelf $out/bin/wired \
+      --add-needed libxkbcommon-x11.so \
+      --add-rpath ${libxkbcommon}/lib
+  '';
+
   meta = {
     description = "Lightweight notification daemon written in Rust";
     homepage = "https://github.com/Toqozz/wired-notify";
