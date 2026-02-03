From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kdenlive: add workaround for broken shaderc pc file
Date: Tue, 03 Feb 2026 18:19:25 +0000
Message-ID: <486634.patch.e848373e2c04@nixpkgs.nixlore.dev>
In-Reply-To: <486634@nixpkgs.nixlore.dev>
References: <486634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486634/commits/e848373e2c049b8df7dd5d350e2d1ea32f850e4a
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/483540
Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/kde/gear/kdenlive/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index 50ffa2dc4b4b..b4a64e85b363 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -16,6 +16,7 @@
   kio-extras,
   opentimelineio,
   frei0r,
+  shaderc,
 }:
 mkKdeDerivation {
   pname = "kdenlive";
@@ -31,6 +32,9 @@ mkKdeDerivation {
     "-DFETCH_OTIO=0"
   ];
 
+  # Workaround until https://github.com/NixOS/nixpkgs/pull/480475 hits master
+  NIX_LDFLAGS = [ "-L${shaderc.lib}/lib -lshaderc_shared" ];
+
   extraNativeBuildInputs = [
     pkg-config
     shared-mime-info
