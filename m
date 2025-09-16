From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zulu25: init at 25.0.0
Date: Tue, 16 Sep 2025 17:27:59 +0000
Message-ID: <443517.patch.3c56e3f908ee@nixpkgs.nixlore.dev>
In-Reply-To: <443517@nixpkgs.nixlore.dev>
References: <443517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443517/commits/3c56e3f908eec29cd97a91e767c0852d48e217f2
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add zulu25, currently the latest version seen using the API at:
https://api.azul.com/metadata/v1/zulu/packages
---
 pkgs/development/compilers/zulu/25.nix | 58 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  1 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/compilers/zulu/25.nix

diff --git a/pkgs/development/compilers/zulu/25.nix b/pkgs/development/compilers/zulu/25.nix
new file mode 100644
index 000000000000..e0be95086313
--- /dev/null
+++ b/pkgs/development/compilers/zulu/25.nix
@@ -0,0 +1,58 @@
+{
+  callPackage,
+  enableJavaFX ? false,
+  ...
+}@args:
+
+let
+  # For Zulu 25, FX and non-FX versions can differ
+  zuluVersion = if enableJavaFX then "25.28.85" else "25.28.85";
+in
+callPackage ./common.nix (
+  {
+    # Details from https://www.azul.com/downloads/?version=java-24&package=jdk
+    # Note that the latest build may differ by platform
+    dists = {
+      x86_64-linux = {
+        inherit zuluVersion;
+        jdkVersion = "25.0.0";
+        hash =
+          if enableJavaFX then
+            "sha256-5Hhob86uCxrrdrFEvNaqPaQEaGrF47jpgUibKkNs1AQ="
+          else
+            "sha256-Fk2QHlokC4wYUW9atVvBH8lomrboKQRa6oRnNW3Ns0A=";
+      };
+
+      aarch64-linux = {
+        inherit zuluVersion;
+        jdkVersion = "25.0.0";
+        hash =
+          if enableJavaFX then
+            "sha256-HmfKOh0X2jcLrEMmKV81nQebtOOJjzpHWe1Ca+qIFYI="
+          else
+            "sha256-tg651UyXukFZVHg0qYzF0BYoHdKz5g50dcukkRMkvLQ=";
+      };
+
+      x86_64-darwin = {
+        inherit zuluVersion;
+        jdkVersion = "25.0.0";
+        hash =
+          if enableJavaFX then
+            "sha256-J5Akv28y3XoJgw5q2Rh4xHv1AV1I33jnPslhxDrTc0E="
+          else
+            "sha256-ws3h0xPZBLeTw3YCFO76IH7Mp98E58QISr3x9rvrwno=";
+      };
+
+      aarch64-darwin = {
+        inherit zuluVersion;
+        jdkVersion = "25.0.0";
+        hash =
+          if enableJavaFX then
+            "sha256-urxxVoayeNW0g0g80eefmG+FMVzVBaBvmMKj+S3URNE="
+          else
+            "sha256-c/ZPa618PfMfunQPvLu+98Glzt7/u13zht15vHKrqbY=";
+      };
+    };
+  }
+  // builtins.removeAttrs args [ "callPackage" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 166fddc32cd2..f885f384bb21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5755,6 +5755,7 @@ with pkgs;
   zulu21 = callPackage ../development/compilers/zulu/21.nix { };
   zulu23 = callPackage ../development/compilers/zulu/23.nix { };
   zulu24 = callPackage ../development/compilers/zulu/24.nix { };
+  zulu25 = callPackage ../development/compilers/zulu/25.nix { };
   zulu = zulu21;
 
   ### DEVELOPMENT / INTERPRETERS
