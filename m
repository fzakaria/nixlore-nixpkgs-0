From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fortune: add updateScript
Date: Mon, 18 Aug 2025 12:36:49 +0000
Message-ID: <434723.patch.05009b1dc1bc@nixpkgs.nixlore.dev>
In-Reply-To: <434723@nixpkgs.nixlore.dev>
References: <434723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434723/commits/05009b1dc1bcfe1693bea950ddae462c08c12a49
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fortune/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fo/fortune/package.nix b/pkgs/by-name/fo/fortune/package.nix
index d84685d72a38..afb7eb22b6c5 100644
--- a/pkgs/by-name/fo/fortune/package.nix
+++ b/pkgs/by-name/fo/fortune/package.nix
@@ -10,6 +10,7 @@
   libxslt,
   docbook-xsl-nons,
   shlomif-cmake-modules,
+  gitUpdater,
   withOffensive ? false,
 }:
 
@@ -75,6 +76,12 @@ stdenv.mkDerivation (finalAttrs: {
     rm $out/share/games/fortunes/men-women*
   '';
 
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "fortune-mod-";
+    };
+  };
+
   meta = {
     mainProgram = "fortune";
     description = "Program that displays a pseudorandom message from a database of quotations";
