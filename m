From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland-bongocat: add versionCheckHook
Date: Wed, 06 Aug 2025 05:38:59 +0000
Message-ID: <431357.patch.a4eecb097601@nixpkgs.nixlore.dev>
In-Reply-To: <431357@nixpkgs.nixlore.dev>
References: <431357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431357/commits/a4eecb097601b1ad337ec540fefbf6d67a911970
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: awwpotato <awwpotato@voidq.com>
---
 pkgs/by-name/wa/wayland-bongocat/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wa/wayland-bongocat/package.nix b/pkgs/by-name/wa/wayland-bongocat/package.nix
index 6079709e47f3..01c5429075ed 100644
--- a/pkgs/by-name/wa/wayland-bongocat/package.nix
+++ b/pkgs/by-name/wa/wayland-bongocat/package.nix
@@ -6,6 +6,7 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
+  versionCheckHook,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wayland-bongocat";
@@ -45,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   # Package information
   meta = {
     description = "Delightful Wayland overlay that displays an animated bongo cat reacting to keyboard input";
