From: "cbarlin" <41846367+cbarlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zulu27: init at 27.0.0
Date: Sat, 31 Oct 2026 09:33:22 +0000
Message-ID: <581317.patch.7ff6f61a11ae@nixpkgs.nixlore.dev>
In-Reply-To: <581317@nixpkgs.nixlore.dev>
References: <581317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581317/commits/7ff6f61a11ae48ada76191a582e9ba6414d34dbf
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c07980ce42228ab71600833db13ed34030f76922)
---
 pkgs/development/compilers/zulu/27.nix | 46 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/compilers/zulu/27.nix

diff --git a/pkgs/development/compilers/zulu/27.nix b/pkgs/development/compilers/zulu/27.nix
new file mode 100644
index 000000000000..ba6866f93865
--- /dev/null
+++ b/pkgs/development/compilers/zulu/27.nix
@@ -0,0 +1,46 @@
+{
+  callPackage,
+  enableJavaFX ? false,
+  ...
+}@args:
+
+let
+  # For Zulu 27, FX and non-FX versions can differ
+  zuluVersion = if enableJavaFX then "27.28.103" else "27.28.101";
+  jdkVersion = "27.0.0";
+in
+callPackage ./common.nix (
+  {
+    # Details from https://www.azul.com/downloads/?version=java-27&package=jdk
+    # Note that the latest build may differ by platform
+    dists = {
+      x86_64-linux = {
+        inherit zuluVersion jdkVersion;
+        hash =
+          if enableJavaFX then
+            "sha256:19wgslvpcz2jk8gwc4gb5y09cssn1s2cakjfm65ilh1wfdpdrpsj"
+          else
+            "sha256:0rq26lvvpz70xkapvnjczdprxbvd5jma4a9d7k0drpxyxp21bg6c";
+      };
+
+      aarch64-linux = {
+        inherit zuluVersion jdkVersion;
+        hash =
+          if enableJavaFX then
+            "sha256:0rwrn0k0wrd4c4x8kcpg4y5w85vy0yi7plfdw0adrqwpnzskbzbm"
+          else
+            "sha256:0f5sib00gy3v4h36iwhizvsdlq1b4ajw7k8z2103ii43ay3bz9cz";
+      };
+
+      aarch64-darwin = {
+        inherit zuluVersion jdkVersion;
+        hash =
+          if enableJavaFX then
+            "sha256:09rbmk80cyzajsq635gq1fvz4ll7v1yjcbx1yv7zp13iqhmiyck8"
+          else
+            "sha256:01wdi9s09dkv96cdv81awigp51x9lblb37j9jnyqx4zs28civ3qd";
+      };
+    };
+  }
+  // removeAttrs args [ "callPackage" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6127f60482dd..c8236f4c2140 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4539,12 +4539,14 @@ with pkgs;
       zulu17 = callPackage ../development/compilers/zulu/17.nix { };
       zulu21 = callPackage ../development/compilers/zulu/21.nix { };
       zulu25 = callPackage ../development/compilers/zulu/25.nix { };
+      zulu27 = callPackage ../development/compilers/zulu/27.nix { };
     })
     zulu8
     zulu11
     zulu17
     zulu21
     zulu25
+    zulu27
     ;
   zulu = zulu21;
 
