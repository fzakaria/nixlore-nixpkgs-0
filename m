From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vp: add update script
Date: Fri, 06 Feb 2026 16:42:39 +0000
Message-ID: <487684.patch.e45fc96846b8@nixpkgs.nixlore.dev>
In-Reply-To: <487684@nixpkgs.nixlore.dev>
References: <487684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487684/commits/e45fc96846b8500066bdf186d54aeada8a4a3e4b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/vp/vp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/vp/vp/package.nix b/pkgs/by-name/vp/vp/package.nix
index 59c1a6cb3bc6..31d0a25c87d0 100644
--- a/pkgs/by-name/vp/vp/package.nix
+++ b/pkgs/by-name/vp/vp/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   fetchFromGitHub,
   stdenv,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-I${lib.getDev SDL_image}/include/SDL"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     homepage = "https://github.com/erikg/vp";
     description = "SDL based picture viewer/slideshow";
