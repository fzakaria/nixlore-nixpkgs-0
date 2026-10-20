From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/25] premake4: migrate to finalAttrs
Date: Tue, 20 Oct 2026 11:52:12 +0000
Message-ID: <576368.patch.4bca894616a6@nixpkgs.nixlore.dev>
In-Reply-To: <576368@nixpkgs.nixlore.dev>
References: <576368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576368/commits/4bca894616a69738f023838d3b07651a3d3d5256
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-opus-4-8
---
 pkgs/development/tools/misc/premake/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/premake/default.nix b/pkgs/development/tools/misc/premake/default.nix
index 6ed590eb6293..fc1d76774bc9 100644
--- a/pkgs/development/tools/misc/premake/default.nix
+++ b/pkgs/development/tools/misc/premake/default.nix
@@ -5,12 +5,12 @@
   unzip,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "premake";
   version = "4.3";
 
   src = fetchurl {
-    url = "mirror://sourceforge/premake/premake-${version}-src.zip";
+    url = "mirror://sourceforge/premake/premake-${finalAttrs.version}-src.zip";
     sha256 = "1017rd0wsjfyq2jvpjjhpszaa7kmig6q1nimw76qx3cjz2868lrn";
   };
 
@@ -35,4 +35,4 @@ stdenv.mkDerivation rec {
     mainProgram = "premake4";
     platforms = lib.platforms.unix;
   };
-}
+})
