From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/68] talkfilters: refactor
Date: Fri, 06 Feb 2026 21:30:29 +0000
Message-ID: <487760.patch.82acdb73e4c4@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/82acdb73e4c4945175147791e2665caf50897c09
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ta/talkfilters/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ta/talkfilters/package.nix b/pkgs/by-name/ta/talkfilters/package.nix
index a628e14f838c..669e65fe3647 100644
--- a/pkgs/by-name/ta/talkfilters/package.nix
+++ b/pkgs/by-name/ta/talkfilters/package.nix
@@ -4,16 +4,12 @@
   fetchurl,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "talkfilters";
   version = "2.3.8";
-in
-
-stdenv.mkDerivation {
-  inherit pname version;
 
   src = fetchurl {
-    url = "http://www.hyperrealm.com/talkfilters/talkfilters-${version}.tar.gz";
+    url = "http://www.hyperrealm.com/talkfilters/talkfilters-${finalAttrs.version}.tar.gz";
     sha256 = "19nc5vq4bnkjvhk8srqddzhcs93jyvpm9r6lzjzwc1mgf08yg0a6";
   };
 
@@ -26,4 +22,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ ikervagyok ];
     platforms = with lib.platforms; unix;
   };
-}
+})
