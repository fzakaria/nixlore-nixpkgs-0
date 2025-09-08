From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wleave: add updateScript
Date: Mon, 08 Sep 2025 21:21:00 +0000
Message-ID: <441309.patch.1fdec5ccddf4@nixpkgs.nixlore.dev>
In-Reply-To: <441309@nixpkgs.nixlore.dev>
References: <441309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441309/commits/1fdec5ccddf4f5f5c26ab50f1dad3577bebd37df
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/wl/wleave/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wl/wleave/package.nix b/pkgs/by-name/wl/wleave/package.nix
index d656610780dc..f9ffefb4e40d 100644
--- a/pkgs/by-name/wl/wleave/package.nix
+++ b/pkgs/by-name/wl/wleave/package.nix
@@ -10,6 +10,7 @@
   glib,
   gtk4,
   gtk4-layer-shell,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "wleave";
@@ -62,6 +63,8 @@ rustPlatform.buildRustPackage rec {
       --zsh <(cat completions/_wleave)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Wayland-native logout script written in GTK4";
     homepage = "https://github.com/AMNatty/wleave";
