From: "rbd03" <154778879+rbd03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visual-paradigm-ce: fix dependency openjdk version as openjdk11
Date: Wed, 14 Oct 2026 15:14:22 +0000
Message-ID: <574033.patch.5b54e841b61b@nixpkgs.nixlore.dev>
In-Reply-To: <574033@nixpkgs.nixlore.dev>
References: <574033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574033/commits/5b54e841b61bcf4f36791c98a8360cfc3c442708
X-GitHub-Login: rbd03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-paradigm-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visual-paradigm-ce/package.nix b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
index bd194a712cec..bdb0920d1b5e 100644
--- a/pkgs/by-name/vi/visual-paradigm-ce/package.nix
+++ b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   copyDesktopItems,
   makeDesktopItem,
-  openjdk,
+  openjdk11,
   writeScript,
 }:
 
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     for bin in Visual_Paradigm Visual_Paradigm_Product_Selector Visual_Paradigm_Shape_Editor; do
       substituteInPlace $out/share/visual-paradigm-ce/Application/bin/$bin \
-        --replace-fail '# INSTALL4J_JAVA_HOME_OVERRIDE=' "INSTALL4J_JAVA_HOME_OVERRIDE=${openjdk}" \
+        --replace-fail '# INSTALL4J_JAVA_HOME_OVERRIDE=' "INSTALL4J_JAVA_HOME_OVERRIDE=${openjdk11}" \
         --replace-fail 'app_home=../../' "app_home=${placeholder "out"}/share/visual-paradigm-ce"
       ln -s $out/share/visual-paradigm-ce/Application/bin/$bin $out/bin/
     done
