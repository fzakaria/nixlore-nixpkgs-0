From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] wleave: add updateScript
Date: Thu, 11 Sep 2025 17:07:16 +0000
Message-ID: <442100.patch.43a5c695d674@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/43a5c695d674f496fb0c187c32743c59739eefc5
X-GitHub-Login: qweered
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
