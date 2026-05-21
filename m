From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tamzen: use installFonts
Date: Thu, 21 May 2026 22:55:20 +0000
Message-ID: <522827.patch.1caa2173cd8a@nixpkgs.nixlore.dev>
In-Reply-To: <522827@nixpkgs.nixlore.dev>
References: <522827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522827/commits/1caa2173cd8ada4578b02dfa5ac3ddb39db7c037
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tamzen/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tamzen/package.nix b/pkgs/by-name/ta/tamzen/package.nix
index 95609b118926..de63305e7a5e 100644
--- a/pkgs/by-name/ta/tamzen/package.nix
+++ b/pkgs/by-name/ta/tamzen/package.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   mkfontscale,
+  installFonts,
   lib,
   stdenv,
 }:
@@ -16,11 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-W5Wqsm5rpzzcbJl2lv6ORAznaAwLcmJ2S6Qo2zIoq9I=";
   };
 
-  nativeBuildInputs = [ mkfontscale ];
+  nativeBuildInputs = [
+    installFonts
+    mkfontscale
+  ];
 
-  installPhase = ''
-    install -m 644 -D otb/*.otb pcf/*.pcf -t "$out/share/fonts/misc"
-    install -m 644 -D psf/*.psf -t "$out/share/consolefonts"
+  postInstall = ''
     mkfontdir "$out/share/fonts/misc"
   '';
 
