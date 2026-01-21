From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autogen: use Guile 3
Date: Wed, 21 Jan 2026 15:02:43 +0000
Message-ID: <482307.patch.8e212992875c@nixpkgs.nixlore.dev>
In-Reply-To: <482307@nixpkgs.nixlore.dev>
References: <482307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482307/commits/8e212992875c6081a9a9eb4b121827f184aa344f
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch to make autogen work with Guile 3 was already added in
 #139361, but back then Guile 2 was still the default, and this
2.2 dependency was made explicit in #247013 .
---
 pkgs/by-name/au/autogen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autogen/package.nix b/pkgs/by-name/au/autogen/package.nix
index e0559379ce25..49ef29559f6f 100644
--- a/pkgs/by-name/au/autogen/package.nix
+++ b/pkgs/by-name/au/autogen/package.nix
@@ -8,7 +8,7 @@
   which,
   pkg-config,
   perl,
-  guile_2_2,
+  guile,
   libxml2,
 }:
 
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
     buildPackages.texinfo
   ];
   buildInputs = [
-    guile_2_2
+    guile
     libxml2
   ];
 
