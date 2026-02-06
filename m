From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/68] poptop: refactor
Date: Fri, 06 Feb 2026 21:30:17 +0000
Message-ID: <487760.patch.c13cca947d95@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/c13cca947d95fc759b7af4a8249b3cf29297e72c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/po/poptop/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/po/poptop/package.nix b/pkgs/by-name/po/poptop/package.nix
index 8796c2b16272..d9723b52fd7b 100644
--- a/pkgs/by-name/po/poptop/package.nix
+++ b/pkgs/by-name/po/poptop/package.nix
@@ -3,17 +3,15 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-let
+
+buildGoModule (finalAttrs: {
   pname = "poptop";
   version = "0.1.8";
-in
-buildGoModule {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "bakks";
     repo = "poptop";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-CwJpkGNTDmtXfJx6GGz2XRU0fMeKl7I3fXm4BJ9MAQ4=";
   };
 
@@ -21,10 +19,10 @@ buildGoModule {
 
   meta = {
     description = "Modern top command that charts system metrics like CPU load, network IO, etc in the terminal";
-    changelog = "https://github.com/bakks/poptop/releases/tag/v${version}";
+    changelog = "https://github.com/bakks/poptop/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/bakks/poptop";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     mainProgram = "poptop";
   };
-}
+})
