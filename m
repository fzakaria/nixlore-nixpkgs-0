From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] virtualboxGuestAdditions: 7.1.12 -> 7.2.0
Date: Thu, 21 Aug 2025 06:19:36 +0000
Message-ID: <435491.patch.80df59d3793d@nixpkgs.nixlore.dev>
In-Reply-To: <435491@nixpkgs.nixlore.dev>
References: <435491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435491/commits/80df59d3793d8f834f872ec2b28ed8345da5694f
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualbox/guest-additions/builder.nix        |  3 ---
 .../virtualbox/guest-additions/default.nix        |  4 ++--
 .../guest-additions-aarch64-fix.patch             | 15 ---------------
 3 files changed, 2 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/virtualbox/guest-additions/guest-additions-aarch64-fix.patch

diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
index 732b3923249a..c89b04605fc4 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
@@ -78,9 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r src/libs/zlib*/
   '';
 
-  # Apply fix for: https://www.virtualbox.org/ticket/22397
-  patches = lib.optional stdenv.hostPlatform.isAarch64 ./guest-additions-aarch64-fix.patch;
-
   postPatch = ''
     set -x
     sed -e 's@MKISOFS --version@MKISOFS -version@' \
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 7c360b9a18cf..0f896464c36d 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -12,9 +12,9 @@
   libX11,
 }:
 let
-  virtualboxVersion = "7.1.12";
+  virtualboxVersion = "7.2.0";
   virtualboxSubVersion = "";
-  virtualboxSha256 = "6f9618f39168898134975f51df7c2d6d5129c0aa82b6ae11cf47f920c70df276";
+  virtualboxSha256 = "4f2804ff27848ea772aee6b637bb1e10ee74ec2da117c257413e2d2c4f670ba0";
 
   platform =
     if stdenv.hostPlatform.isAarch64 then
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/guest-additions-aarch64-fix.patch b/pkgs/applications/virtualization/virtualbox/guest-additions/guest-additions-aarch64-fix.patch
deleted file mode 100644
index e787da94dcc1..000000000000
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/guest-additions-aarch64-fix.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/configure b/configure
-index e845993..a5b526e 100644q
---- a/configure
-+++ b/configure
-@@ -422,6 +422,10 @@ check_environment()
-         BUILD_MACHINE='sparc32'
-         BUILD_CPU='blend'
-         ;;
-+    aarch64)
-+        BUILD_MACHINE='arm64'
-+        BUILD_CPU='blend'
-+        ;;
-     *)
-       log_failure "Cannot determine system"
-       exit 1
\ No newline at end of file
