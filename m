From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] why3: switch to finalAttrs
Date: Sun, 22 Feb 2026 14:29:08 +0000
Message-ID: <493042.patch.d635a6bc4521@nixpkgs.nixlore.dev>
In-Reply-To: <493042@nixpkgs.nixlore.dev>
References: <493042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493042/commits/d635a6bc4521136a16b1e562dc4b9457642f9742
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/why3/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wh/why3/package.nix b/pkgs/by-name/wh/why3/package.nix
index 842b98765e5e..3c9c175312bb 100644
--- a/pkgs/by-name/wh/why3/package.nix
+++ b/pkgs/by-name/wh/why3/package.nix
@@ -14,19 +14,19 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "why3";
   inherit version;
 
   src = fetchurl {
-    url = "https://why3.gitlabpages.inria.fr/releases/${pname}-${version}.tar.gz";
+    url = "https://why3.gitlabpages.inria.fr/releases/why3-${finalAttrs.version}.tar.gz";
     hash =
       {
         "1.8.2" = "sha256-t9ES7dW8zmvM4AI9K8g06yrhocQteupE/6Ek1km1C+o=";
         "1.7.2" = "sha256-VaSG/FiO2MDdSSFXGJJrIylQx0LPwtT8AF7TpPVZhCQ=";
         "1.6.0" = "sha256-hFvM6kHScaCtcHCc6Vezl9CR7BFbiKPoTEh7kj0ZJxw=";
       }
-      ."${version}";
+      ."${finalAttrs.version}";
   };
 
   strictDeps = true;
@@ -115,4 +115,4 @@ stdenv.mkDerivation rec {
       vbgl
     ];
   };
-}
+})
