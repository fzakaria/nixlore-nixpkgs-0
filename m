From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ravedude: enable building on darwin
Date: Sun, 21 Dec 2025 15:54:57 +0000
Message-ID: <472986.patch.2706482ff5d8@nixpkgs.nixlore.dev>
In-Reply-To: <472986@nixpkgs.nixlore.dev>
References: <472986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472986/commits/2706482ff5d847b2b545e9e0b24116102f43512d
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ravedude/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/ravedude/package.nix b/pkgs/by-name/ra/ravedude/package.nix
index b4e794660286..218fe53555d3 100644
--- a/pkgs/by-name/ra/ravedude/package.nix
+++ b/pkgs/by-name/ra/ravedude/package.nix
@@ -9,6 +9,7 @@
   nix-update-script,
   testers,
   ravedude,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,7 +28,7 @@ rustPlatform.buildRustPackage rec {
     makeBinaryWrapper
   ];
 
-  buildInputs = [ udev ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ udev ];
 
   postInstall = ''
     wrapProgram $out/bin/ravedude --suffix PATH : ${lib.makeBinPath [ avrdude ]}
@@ -48,7 +49,7 @@ rustPlatform.buildRustPackage rec {
       mit # or
       asl20
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       rvarago
       liff
