From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu26: init at 26.32.13
Date: Sat, 01 Aug 2026 16:19:38 +0000
Message-ID: <548123.patch.32f383b4be6b@nixpkgs.nixlore.dev>
In-Reply-To: <548123@nixpkgs.nixlore.dev>
References: <548123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548123/commits/32f383b4be6b29f82e27dc01937792fd86e86319
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zulu/26.nix | 45 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/compilers/zulu/26.nix

diff --git a/pkgs/development/compilers/zulu/26.nix b/pkgs/development/compilers/zulu/26.nix
new file mode 100644
index 000000000000..3d4c3aea1ace
--- /dev/null
+++ b/pkgs/development/compilers/zulu/26.nix
@@ -0,0 +1,45 @@
+{
+  callPackage,
+  enableJavaFX ? false,
+  ...
+}@args:
+
+let
+  zuluVersion = "26.32.13";
+  jdkVersion = "26.0.2";
+in
+callPackage ./common.nix (
+  {
+    # Details from https://www.azul.com/downloads/?version=java-26&package=jdk
+    # Note that the latest build may differ by platform
+    dists = {
+      x86_64-linux = {
+        inherit zuluVersion jdkVersion;
+        hash =
+          if enableJavaFX then
+            "sha256-Fhp5IZQVxbMeuJkA9ou1IcLknV+RSchvKSZ0qvknEAg="
+          else
+            "sha256-S3wRSReuvQ/GKE/HERJF13R6TZYDvRLYazhLGrydV10=";
+      };
+
+      aarch64-linux = {
+        inherit zuluVersion jdkVersion;
+        hash =
+          if enableJavaFX then
+            "sha256-2R2xJ1s2phCOqE4riZP2PmvSLrnI4Vh6pOHXCJYQX8k="
+          else
+            "sha256-WyIvzgtwdqEKx647EAmmwsr081vE6B3nIBCvZ1DF4UY=";
+      };
+
+      aarch64-darwin = {
+        inherit zuluVersion jdkVersion;
+        hash =
+          if enableJavaFX then
+            "sha256-CpWtHU/wMi/qicTQSSvSFIUBvn6+dgsTiXjJynaPjXE="
+          else
+            "sha256-TplY/EWdjdcvxRshMUsgtngTL8VCkV2fqojRCkoTe6I=";
+      };
+    };
+  }
+  // removeAttrs args [ "callPackage" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a7416ead8f4..b16cb36dafaa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4237,12 +4237,14 @@ with pkgs;
       zulu17 = callPackage ../development/compilers/zulu/17.nix { };
       zulu21 = callPackage ../development/compilers/zulu/21.nix { };
       zulu25 = callPackage ../development/compilers/zulu/25.nix { };
+      zulu26 = callPackage ../development/compilers/zulu/26.nix { };
     })
     zulu8
     zulu11
     zulu17
     zulu21
     zulu25
+    zulu26
     ;
   zulu = zulu21;
 
