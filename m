From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fop: use finalAttrs
Date: Sun, 24 May 2026 02:29:33 +0000
Message-ID: <523516.patch.5ac81d96ee50@nixpkgs.nixlore.dev>
In-Reply-To: <523516@nixpkgs.nixlore.dev>
References: <523516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523516/commits/5ac81d96ee50756d73976086665519098af738e3
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fop/package.nix b/pkgs/by-name/fo/fop/package.nix
index 3b0aced900e1..34db373d0130 100644
--- a/pkgs/by-name/fo/fop/package.nix
+++ b/pkgs/by-name/fo/fop/package.nix
@@ -7,12 +7,12 @@
   stripJavaArchivesHook,
 }:
 
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "fop";
   version = "2.11";
 
   src = fetchurl {
-    url = "https://dlcdn.apache.org/xmlgraphics/fop/source/fop-${version}-src.tar.gz";
+    url = "https://dlcdn.apache.org/xmlgraphics/fop/source/fop-${finalAttrs.version}-src.tar.gz";
     hash = "sha256-uY6cUjmyuenfK3jAWvugsYa5qg8rbnvRZZ6qA/g2fZM=";
   };
 
@@ -75,4 +75,4 @@ maven.buildMavenPackage rec {
       binaryBytecode # source bundles dependencies as jars
     ];
   };
-}
+})
