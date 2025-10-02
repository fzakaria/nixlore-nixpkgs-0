From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cage: 0.2.0 -> 0.2.1
Date: Thu, 02 Oct 2025 08:16:58 +0000
Message-ID: <447944.patch.1999606c8ce9@nixpkgs.nixlore.dev>
In-Reply-To: <447944@nixpkgs.nixlore.dev>
References: <447944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447944/commits/1999606c8ce9812841cbf6f3cd98c05de73679d9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cage/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cage/package.nix b/pkgs/by-name/ca/cage/package.nix
index af84ccaea812..842dd037d028 100644
--- a/pkgs/by-name/ca/cage/package.nix
+++ b/pkgs/by-name/ca/cage/package.nix
@@ -8,7 +8,7 @@
   wayland-scanner,
   scdoc,
   makeWrapper,
-  wlroots_0_18,
+  wlroots_0_19,
   wayland,
   wayland-protocols,
   pixman,
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cage";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "cage-kiosk";
     repo = "cage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2SFtz62z0EF8cpFTC6wGi125MD4a5mkXqP/C+7fH+3g=";
+    hash = "sha256-P9MhIl2YIE2hwT5Yr0Cpes5S12evb0aj9oOPLeehkw0=";
   };
 
   depsBuildBuild = [
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    wlroots_0_18
+    wlroots_0_19
     wayland
     wayland-protocols
     pixman
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     libX11
   ];
 
-  postFixup = lib.optionalString wlroots_0_18.enableXWayland ''
+  postFixup = lib.optionalString wlroots_0_19.enableXWayland ''
     wrapProgram $out/bin/cage --prefix PATH : "${xwayland}/bin"
   '';
 
