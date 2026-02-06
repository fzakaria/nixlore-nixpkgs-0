From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/68] jwtinfo: refactor
Date: Fri, 06 Feb 2026 21:29:59 +0000
Message-ID: <487760.patch.ca2f11ef2f76@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/ca2f11ef2f76f7b247117bc6e985d6f01a4b8828
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/jw/jwtinfo/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/jw/jwtinfo/package.nix b/pkgs/by-name/jw/jwtinfo/package.nix
index 6935da97ddc5..f21b4b6f6331 100644
--- a/pkgs/by-name/jw/jwtinfo/package.nix
+++ b/pkgs/by-name/jw/jwtinfo/package.nix
@@ -3,17 +3,15 @@
   rustPlatform,
   fetchFromGitHub,
 }:
-let
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jwtinfo";
   version = "0.6.1";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "lmammino";
     repo = "jwtinfo";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-o2SbPTnYSqsjpTl1Z8uSZZLeHx4lxunwDdig4UuVFKg=";
   };
 
@@ -22,9 +20,9 @@ rustPlatform.buildRustPackage {
   meta = {
     description = "Command-line tool to get information about JWTs";
     homepage = "https://github.com/lmammino/jwtinfo";
-    changelog = "https://github.com/lmammino/jwtinfo/releases/tag/v${version}";
+    changelog = "https://github.com/lmammino/jwtinfo/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     mainProgram = "jwtinfo";
   };
-}
+})
