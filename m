From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] man-pages: 6.16 -> 6.17
Date: Mon, 16 Feb 2026 02:20:40 +0000
Message-ID: <490910.patch.5a61f0c9aa64@nixpkgs.nixlore.dev>
In-Reply-To: <490910@nixpkgs.nixlore.dev>
References: <490910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490910/commits/5a61f0c9aa64410d8b40b2d353d7936873a54ad1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lore.kernel.org/linux-man/aYy41v6tYda2Qc_1@devuan/
---
 pkgs/by-name/ma/man-pages/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
index 6aa04f9e6baa..a27a8d3b9539 100644
--- a/pkgs/by-name/ma/man-pages/package.nix
+++ b/pkgs/by-name/ma/man-pages/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "man-pages";
-  version = "6.16";
+  version = "6.17";
 
   src = fetchurl {
     url = "mirror://kernel/linux/docs/man-pages/man-pages-${finalAttrs.version}.tar.xz";
-    hash = "sha256-jiR6vXXNgICc/ghpbIG4xwaQWDsEV0lISyQvtDYx16M=";
+    hash = "sha256-0Y8hpgKwl3ilqQlr8b6EQbdzPpmBUEdKzPcD0WX06/Q=";
   };
 
   nativeInstallCheckInputs = [
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    # Check for a few well‐known man pages
+    # Check for a few well-known man pages
     for page in ldd write printf null hosts random ld.so; do
       man -M "$out/share/man" -P cat "$page" >/dev/null
     done
