From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] itgmania: fix version string
Date: Fri, 20 Mar 2026 11:08:11 +0000
Message-ID: <501591.patch.411c45caa46d@nixpkgs.nixlore.dev>
In-Reply-To: <501591@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591/commits/411c45caa46d0bdd95d0aa71f828a721a40a9a46
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It showed up as 1.2.1-BETA-UNKNOWN before.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/it/itgmania/unwrapped.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/it/itgmania/unwrapped.nix b/pkgs/by-name/it/itgmania/unwrapped.nix
index b18d2b7ad010..f0d65de916e3 100644
--- a/pkgs/by-name/it/itgmania/unwrapped.nix
+++ b/pkgs/by-name/it/itgmania/unwrapped.nix
@@ -54,7 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
     udev
   ];
 
-  cmakeFlags = lib.optionals (!stdenv.hostPlatform.isx86) [ "-DWITH_MINIMAID=off" ];
+  cmakeFlags = [
+    "-DWITH_FULL_RELEASE=on"
+    "-DWITH_NIGHTLY_RELEASE=off"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isx86) [ "-DWITH_MINIMAID=off" ];
 
   postInstall = ''
     mkdir -p $out/share/icons/hicolor/scalable/apps/
