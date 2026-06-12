From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] highlight: refactor derivation, remove lua5 alias
Date: Fri, 12 Jun 2026 14:52:09 +0000
Message-ID: <531052.patch.5d7999dd6be0@nixpkgs.nixlore.dev>
In-Reply-To: <531052@nixpkgs.nixlore.dev>
References: <531052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531052/commits/5d7999dd6be0e23a6d7c86163ec6c418f738d35f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/tools/text/highlight/default.nix | 9 ++++++---
 pkgs/top-level/all-packages.nix       | 4 +---
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
index 53385e666527..2477c463523e 100644
--- a/pkgs/tools/text/highlight/default.nix
+++ b/pkgs/tools/text/highlight/default.nix
@@ -13,14 +13,17 @@
 }:
 
 let
-  self = stdenv.mkDerivation rec {
+  self = stdenv.mkDerivation (finalAttrs: {
     pname = "highlight";
     version = "4.20";
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     src = fetchFromGitLab {
       owner = "saalen";
       repo = "highlight";
-      rev = "v${version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-fMIyMR9RA60hdy1eniJkvLHK+WJPuVehWMyS9Lt6iQ4=";
     };
 
@@ -78,7 +81,7 @@ let
       platforms = lib.platforms.unix;
       maintainers = [ ];
     };
-  };
+  });
 
 in
 if stdenv.hostPlatform.isDarwin then self else perl.pkgs.toPerlModule self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aabb698ddef4..fa5e4b4055c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2223,9 +2223,7 @@ with pkgs;
     threadsafe = true;
   };
 
-  highlight = callPackage ../tools/text/highlight {
-    lua = lua5;
-  };
+  highlight = callPackage ../tools/text/highlight { };
 
   host = bind.host;
 
