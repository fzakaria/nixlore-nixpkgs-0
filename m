From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.jdk-no-jcef-17: enable `--disable-warnings-as-errors`.
Date: Sat, 02 Aug 2025 18:44:57 +0000
Message-ID: <430439.patch.99d632225475@nixpkgs.nixlore.dev>
In-Reply-To: <430439@nixpkgs.nixlore.dev>
References: <430439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430439/commits/99d6322254750da5165d3841f3e594fb730e190d
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/17.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/17.nix b/pkgs/development/compilers/jetbrains-jdk/17.nix
index fe215fcf79ad..a65538c99c18 100644
--- a/pkgs/development/compilers/jetbrains-jdk/17.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/17.nix
@@ -87,7 +87,7 @@ openjdk17.overrideAttrs (oldAttrs: rec {
         -i jb/project/tools/linux/scripts/mkimages_${arch}.sh
 
     patchShebangs .
-    ./jb/project/tools/linux/scripts/mkimages_${arch}.sh ${build} ${
+    ./jb/project/tools/linux/scripts/mkimages_${arch}.sh -w ${build} ${
       if debugBuild then "fd" else (if withJcef then "jcef" else "nomod")
     }
 
