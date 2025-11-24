From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] sway-launcher-desktop: add updateScript
Date: Mon, 24 Nov 2025 23:39:27 +0000
Message-ID: <464747.patch.b5d918fcb241@nixpkgs.nixlore.dev>
In-Reply-To: <464747@nixpkgs.nixlore.dev>
References: <464747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464747/commits/b5d918fcb2412c73f7b1b4574c668a4844a5a3dc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-launcher-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sw/sway-launcher-desktop/package.nix b/pkgs/by-name/sw/sway-launcher-desktop/package.nix
index 66ab3118b5ba..f4a672afe321 100644
--- a/pkgs/by-name/sw/sway-launcher-desktop/package.nix
+++ b/pkgs/by-name/sw/sway-launcher-desktop/package.nix
@@ -5,6 +5,7 @@
   gawk,
   fetchFromGitHub,
   makeWrapper,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,6 +41,8 @@ stdenv.mkDerivation rec {
       }
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "TUI Application launcher with Desktop Entry support";
     mainProgram = "sway-launcher-desktop";
