From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "kdePackages.kdenlive: add workaround for broken shaderc pc file"
Date: Wed, 04 Feb 2026 16:14:07 +0000
Message-ID: <486958.patch.d2ad4927791a@nixpkgs.nixlore.dev>
In-Reply-To: <486958@nixpkgs.nixlore.dev>
References: <486958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486958/commits/d2ad4927791a61485a2324a3cb3a3d8518c48712
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e848373e2c049b8df7dd5d350e2d1ea32f850e4a.
---
 pkgs/kde/gear/kdenlive/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index b4a64e85b363..50ffa2dc4b4b 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -16,7 +16,6 @@
   kio-extras,
   opentimelineio,
   frei0r,
-  shaderc,
 }:
 mkKdeDerivation {
   pname = "kdenlive";
@@ -32,9 +31,6 @@ mkKdeDerivation {
     "-DFETCH_OTIO=0"
   ];
 
-  # Workaround until https://github.com/NixOS/nixpkgs/pull/480475 hits master
-  NIX_LDFLAGS = [ "-L${shaderc.lib}/lib -lshaderc_shared" ];
-
   extraNativeBuildInputs = [
     pkg-config
     shared-mime-info
