From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/68] gitopper: refactor
Date: Fri, 06 Feb 2026 21:29:54 +0000
Message-ID: <487760.patch.c8d7c8b99b82@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/c8d7c8b99b8230263c5c8b21a8af55105c4cf702
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gi/gitopper/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/gitopper/package.nix b/pkgs/by-name/gi/gitopper/package.nix
index e1b5d8b9674f..37968a86892a 100644
--- a/pkgs/by-name/gi/gitopper/package.nix
+++ b/pkgs/by-name/gi/gitopper/package.nix
@@ -5,21 +5,19 @@
   git,
   makeWrapper,
 }:
-let
+
+buildGoModule (finalAttrs: {
   pname = "gitopper";
   version = "0.0.20";
-in
-buildGoModule {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "miekg";
     repo = "gitopper";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-y0gzoXSIQDQ6TMVsAijPaN0sRqFEtTKyd297YxXAukM=";
   };
 
-  ldflags = [ "-X main.Version=${version}" ];
+  ldflags = [ "-X main.Version=${finalAttrs.version}" ];
 
   vendorHash = "sha256-b9lLOGk0h0kaWuZb142V8ojfpstRhzC9q2kSu0q7r7I=";
 
@@ -51,4 +49,4 @@ buildGoModule {
     maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     mainProgram = "gitopper";
   };
-}
+})
