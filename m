From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] mill: fix preferLocalBuild typo
Date: Fri, 14 Aug 2026 21:09:02 +0000
Message-ID: <552787.patch.c7669ff9c0d8@nixpkgs.nixlore.dev>
In-Reply-To: <552787@nixpkgs.nixlore.dev>
References: <552787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552787/commits/c7669ff9c0d8b190eb6e29a09e4e3e7c8110dc52
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was spelled preferLocal, which Nix does not recognise, so it reached
the derivation as an inert environment variable and the comment above it
never took effect.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/mi/mill/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index cf93cf64d9e6..9f8233dd0f97 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -51,7 +51,7 @@ stdenvNoCC.mkDerivation rec {
   dontBuild = true;
 
   # this is mostly downloading a pre-built artifact
-  preferLocal = true;
+  preferLocalBuild = true;
 
   installPhase = ''
     runHook preInstall
