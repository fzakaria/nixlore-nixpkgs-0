From: "seike" <seike@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] update codes based on review
Date: Sun, 28 Sep 2025 14:15:27 +0000
Message-ID: <446920.patch.63aecbec0dd0@nixpkgs.nixlore.dev>
In-Reply-To: <446920@nixpkgs.nixlore.dev>
References: <446920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446920/commits/63aecbec0dd0ed4486e09335ef3228435cf9680c
X-GitHub-Login: seikeundso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpki-client/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/rp/rpki-client/package.nix b/pkgs/by-name/rp/rpki-client/package.nix
index 7cdde51ae8a8..2a7bcfe23158 100644
--- a/pkgs/by-name/rp/rpki-client/package.nix
+++ b/pkgs/by-name/rp/rpki-client/package.nix
@@ -15,22 +15,23 @@
 }:
 
 let
+  version = "9.6";
   openbsd = fetchFromGitHub {
     name = "portable";
     owner = "rpki-client";
     repo = "rpki-client-openbsd";
-    tag = "rpki-client-9.6";
-    sha256 = "sha256-mdg2gbwG+sm+a3HtLhzVy1pHtuTf8RmkrQFq5yKfrKA=";
+    tag = "rpki-client-${version}";
+    hash = "sha256-Zef7uxD0jh1xdqPh+7R0bMNSPHucfXkDDU0q2JC6kGg=";
   };
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "rpki-client";
-  version = "9.6";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "rpki-client";
     repo = "rpki-client-portable";
-    tag = "${finalAttrs.version}";
+    tag = version;
     hash = "sha256-emwYvo4sayLOBMLuqwk+HiJfyZ+UsVh4wZsk6ol0k1M=";
   };
 
@@ -61,4 +62,4 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ seike ];
     platforms = lib.platforms.linux;
   };
-})
+}
