From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] waylogout: unstable-2023-06-09 -> 0.3-unstable-2025-07-30
Date: Tue, 18 Nov 2025 20:28:59 +0000
Message-ID: <462998.patch.900ac8147989@nixpkgs.nixlore.dev>
In-Reply-To: <462998@nixpkgs.nixlore.dev>
References: <462998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462998/commits/900ac814798958365ddf80ca6bee25031698a316
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/loserMcloser/waylogout/compare/f90e1b8b0f67a2694fafca7beb32828493f3f78e...e3ab4da6c7d883213b797153cd66d3dca8d3af62
---
 pkgs/by-name/wa/waylogout/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waylogout/package.nix b/pkgs/by-name/wa/waylogout/package.nix
index 51eeed5f06f2..ac420708ff6a 100644
--- a/pkgs/by-name/wa/waylogout/package.nix
+++ b/pkgs/by-name/wa/waylogout/package.nix
@@ -12,17 +12,18 @@
   cairo,
   gdk-pixbuf,
   scdoc,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
   pname = "waylogout";
-  version = "unstable-2023-06-09";
+  version = "0.3-unstable-2025-07-30";
 
   src = fetchFromGitHub {
     owner = "loserMcloser";
     repo = "waylogout";
-    rev = "f90e1b8b0f67a2694fafca7beb32828493f3f78e";
-    hash = "sha256-YQtX4t6q2NybuKU3lVcn5XhC0nXcPfEbcXbuFmDZOrw=";
+    rev = "e3ab4da6c7d883213b797153cd66d3dca8d3af62";
+    hash = "sha256-VpDPsIq8Si203mOlY1qNcczsLcK5T9SGBkc+TvVbdXE=";
   };
 
   nativeBuildInputs = [
@@ -41,6 +42,10 @@ stdenv.mkDerivation {
     gdk-pixbuf
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Graphical logout/suspend/reboot/shutdown dialog for wayland";
     homepage = "https://github.com/loserMcloser/waylogout";
