From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/68] opengfw: refactor
Date: Fri, 06 Feb 2026 21:30:14 +0000
Message-ID: <487760.patch.b61faa6ca10a@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/b61faa6ca10a9b8d55b926e3ab1a20465a0517cf
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/op/opengfw/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/opengfw/package.nix b/pkgs/by-name/op/opengfw/package.nix
index 2281181c077f..c27eb1ab6b38 100644
--- a/pkgs/by-name/op/opengfw/package.nix
+++ b/pkgs/by-name/op/opengfw/package.nix
@@ -3,22 +3,22 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-let
+
+buildGoModule (finalAttrs: {
   pname = "opengfw";
   version = "0.4.1";
-in
-buildGoModule {
-  inherit pname version;
-  env.CGO_ENABLED = 0;
-  vendorHash = "sha256-F8jTvgxOhOGVtl6B8u0xAIvjNwVjBtvAhApzjIgykpY=";
 
   src = fetchFromGitHub {
     owner = "apernet";
     repo = "opengfw";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6PFfsPfLzzeaImcteX9u/k5pwe3cvSQwT90TCizA3gI=";
   };
 
+  vendorHash = "sha256-F8jTvgxOhOGVtl6B8u0xAIvjNwVjBtvAhApzjIgykpY=";
+
+  env.CGO_ENABLED = 0;
+
   meta = {
     mainProgram = "OpenGFW";
     description = "Flexible, easy-to-use, open source implementation of GFW on Linux";
@@ -34,4 +34,4 @@ buildGoModule {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ eum3l ];
   };
-}
+})
