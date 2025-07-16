From: "aoli-al" <aoli.al@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-jdk-17: fix build
Date: Wed, 16 Jul 2025 15:18:34 +0000
Message-ID: <425814.patch.baba5f0b1d72@nixpkgs.nixlore.dev>
In-Reply-To: <425814@nixpkgs.nixlore.dev>
References: <425814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425814/commits/baba5f0b1d728d708c57376e590885630c528d59
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/17.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/17.nix b/pkgs/development/compilers/jetbrains-jdk/17.nix
index 8b0a0104b2f5..f15d3576a6cf 100644
--- a/pkgs/development/compilers/jetbrains-jdk/17.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/17.nix
@@ -77,13 +77,14 @@ openjdk17.overrideAttrs (oldAttrs: rec {
         -e "s/SOURCE_DATE_EPOCH=.*//" \
         -e "s/export SOURCE_DATE_EPOCH//" \
         -i jb/project/tools/common/scripts/common.sh
-    sed -i "s/STATIC_CONF_ARGS/STATIC_CONF_ARGS \$configureFlags/" jb/project/tools/linux/scripts/mkimages_${arch}.sh
+    sed -i "s|STATIC_CONF_ARGS|STATIC_CONF_ARGS $configureFlags|" jb/project/tools/linux/scripts/mkimages_${arch}.sh
     sed \
         -e "s/create_image_bundle \"jb/#/" \
         -e "s/echo Creating /exit 0 #/" \
         -i jb/project/tools/linux/scripts/mkimages_${arch}.sh
 
     patchShebangs .
+    export BOOT_JDK
     ./jb/project/tools/linux/scripts/mkimages_${arch}.sh ${build} ${
       if debugBuild then "fd" else (if withJcef then "jcef" else "nomod")
     }
