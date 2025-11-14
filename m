From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zulu23: drop
Date: Fri, 14 Nov 2025 21:08:24 +0000
Message-ID: <461707.patch.cd32dbcac137@nixpkgs.nixlore.dev>
In-Reply-To: <461707@nixpkgs.nixlore.dev>
References: <461707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461707/commits/cd32dbcac1372437660e5e15aa9964e01ee635ec
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zulu/23.nix | 54 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/development/compilers/zulu/23.nix

diff --git a/pkgs/development/compilers/zulu/23.nix b/pkgs/development/compilers/zulu/23.nix
deleted file mode 100644
index 836d545ab2af..000000000000
--- a/pkgs/development/compilers/zulu/23.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  callPackage,
-  enableJavaFX ? false,
-  ...
-}@args:
-
-callPackage ./common.nix (
-  {
-    # Details from https://www.azul.com/downloads/?version=java-23-lts&package=jdk
-    # Note that the latest build may differ by platform
-    dists = {
-      x86_64-linux = {
-        zuluVersion = "23.28.85";
-        jdkVersion = "23.0.0";
-        hash =
-          if enableJavaFX then
-            "sha256-HEQ0lxHsoyHG+ZWIlWsbkqMf/rauARafzWoiElRwekA="
-          else
-            "sha256-a1YPqBMaWkoruNFoSckLyx00LCOZNsowlSn2L3XCDJA=";
-      };
-
-      aarch64-linux = {
-        zuluVersion = "23.28.85";
-        jdkVersion = "23.0.0";
-        hash =
-          if enableJavaFX then
-            throw "JavaFX is not available for aarch64-linux"
-          else
-            "sha256-/i+ch7BMAwMQ1C4e3shp9BHuQ67vVXfmIK1YKs7L24M=";
-      };
-
-      x86_64-darwin = {
-        zuluVersion = "23.28.85";
-        jdkVersion = "23.0.0";
-        hash =
-          if enableJavaFX then
-            "sha256-1/YmLWA/men8jMjnhkZVMf2irf6Tc/5x7UECxqKJcL4="
-          else
-            "sha256-rEr8M3KF9Z95gV8sHqi5lQD2RJjtssZx8Q8goy6danw=";
-      };
-
-      aarch64-darwin = {
-        zuluVersion = "23.28.85";
-        jdkVersion = "23.0.0";
-        hash =
-          if enableJavaFX then
-            "sha256-TumPJoHmvklMlcpF4PFY/Arcdc5fkX5z0xeIuNFxluQ="
-          else
-            "sha256-gFvfJL0RQgIOATLTMdfa+fStUCrdHYC3rxy0j5eNVDc=";
-      };
-    };
-  }
-  // removeAttrs args [ "callPackage" ]
-)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 54a75385c096..d452b1acc992 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1686,6 +1686,7 @@ mapAliases {
   zotify = throw "zotify has been removed due to lack of upstream maintenance"; # Added 2025-09-26
   zq = throw "zq has been replaced by zed"; # Converted to throw 2025-10-26
   zsh-git-prompt = throw "zsh-git-prompt was removed as it is unmaintained upstream"; # Added 2025-08-28
+  zulu23 = throw "Zulu OpenJDK 23 was removed as it has reached its end of life"; # Added 2025-11-14
   zyn-fusion = throw "'zyn-fusion' has been renamed to/replaced by 'zynaddsubfx'"; # Converted to throw 2025-10-27
   # keep-sorted end
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d79a0a739829..65c8030437c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5427,7 +5427,6 @@ with pkgs;
       zulu11 = callPackage ../development/compilers/zulu/11.nix { };
       zulu17 = callPackage ../development/compilers/zulu/17.nix { };
       zulu21 = callPackage ../development/compilers/zulu/21.nix { };
-      zulu23 = callPackage ../development/compilers/zulu/23.nix { };
       zulu24 = callPackage ../development/compilers/zulu/24.nix { };
       zulu25 = callPackage ../development/compilers/zulu/25.nix { };
     })
@@ -5435,7 +5434,6 @@ with pkgs;
     zulu11
     zulu17
     zulu21
-    zulu23
     zulu24
     zulu25
     ;
