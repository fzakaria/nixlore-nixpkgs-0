From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpie-desktop: use finalAttrs
Date: Mon, 02 Nov 2026 10:15:06 +0000
Message-ID: <582177.patch.2847ae337000@nixpkgs.nixlore.dev>
In-Reply-To: <582177@nixpkgs.nixlore.dev>
References: <582177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582177/commits/2847ae337000bcaae2a6a8ab5037f621fac8441d
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpie-desktop/package.nix | 24 +++++++++-------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ht/httpie-desktop/package.nix b/pkgs/by-name/ht/httpie-desktop/package.nix
index 7cd383b1fba5..99b85450ac8b 100644
--- a/pkgs/by-name/ht/httpie-desktop/package.nix
+++ b/pkgs/by-name/ht/httpie-desktop/package.nix
@@ -4,32 +4,28 @@
   fetchurl,
   stdenv,
 }:
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "httpie-desktop";
   version = "2025.2.0";
 
   src =
     if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
-        url = "https://github.com/httpie/desktop/releases/download/v${version}/HTTPie-${version}-arm64.AppImage";
+        url = "https://github.com/httpie/desktop/releases/download/v${finalAttrs.version}/HTTPie-${finalAttrs.version}-arm64.AppImage";
         hash = "sha256-FBzjlYwgCULgjaJUPALlqqRj7fZMps7hybt5m5EkeAo=";
       }
     else
       fetchurl {
-        url = "https://github.com/httpie/desktop/releases/download/v${version}/HTTPie-${version}.AppImage";
+        url = "https://github.com/httpie/desktop/releases/download/v${finalAttrs.version}/HTTPie-${finalAttrs.version}.AppImage";
         hash = "sha256-qFDiFXQbYAhweQhgYfZW/lUMtmw09tqT9t/GPJRtZU8=";
       };
 
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      install -Dm644 ${contents}/httpie.desktop $out/share/applications/httpie.desktop
-      substituteInPlace $out/share/applications/httpie.desktop \
-        --replace-fail 'Exec=AppRun' 'Exec=httpie-desktop'
-      cp -r ${contents}/usr/share/* $out/share
-    '';
+  extraInstallCommands = ''
+    install -Dm644 ${finalAttrs.contents}/httpie.desktop $out/share/applications/httpie.desktop
+    substituteInPlace $out/share/applications/httpie.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=httpie-desktop'
+    cp -r ${finalAttrs.contents}/usr/share/* $out/share
+  '';
 
   meta = {
     description = "Cross-platform API testing client for humans. Painlessly test REST, GraphQL, and HTTP APIs";
@@ -42,4 +38,4 @@ appimageTools.wrapType2 rec {
       "aarch64-linux"
     ];
   };
-}
+})
