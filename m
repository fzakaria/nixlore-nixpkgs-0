From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chuckya: fix `passthru.src`
Date: Mon, 19 Oct 2026 23:40:30 +0000
Message-ID: <576163.patch.358b707076a2@nixpkgs.nixlore.dev>
In-Reply-To: <576163@nixpkgs.nixlore.dev>
References: <576163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576163/commits/358b707076a26d75b4374387fb8b46a3f0116b0a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using the `applyPatches` derivation here breaks the update script
---
 pkgs/by-name/ch/chuckya/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ch/chuckya/package.nix b/pkgs/by-name/ch/chuckya/package.nix
index 35512badfff0..f999b4e9d5d4 100644
--- a/pkgs/by-name/ch/chuckya/package.nix
+++ b/pkgs/by-name/ch/chuckya/package.nix
@@ -11,14 +11,11 @@
 }:
 
 let
-  src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "TheEssem";
-      repo = "mastodon";
-      rev = "a7610aa2b86ffdcabc86008cca4234f135f642bd";
-      hash = "sha256-c786uMkC0fEj3h4FKTGzz+GADUOfWCfTziLOCM0xWSI=";
-    };
-    inherit patches;
+  src = fetchFromGitHub {
+    owner = "TheEssem";
+    repo = "mastodon";
+    rev = "a7610aa2b86ffdcabc86008cca4234f135f642bd";
+    hash = "sha256-c786uMkC0fEj3h4FKTGzz+GADUOfWCfTziLOCM0xWSI=";
   };
 in
 
@@ -26,7 +23,7 @@ in
   pname = "chuckya";
   version = "0-unstable-2026-09-25";
 
-  srcOverride = src;
+  srcOverride = applyPatches { inherit src patches; };
 
   inherit gemset yarnMissingHashes yarnHash;
 }).overrideAttrs
