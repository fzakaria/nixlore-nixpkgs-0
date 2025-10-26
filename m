From: "Chris Hodapp" <chris@hodapp.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Refactor variant package structure
Date: Sun, 26 Oct 2025 03:39:23 +0000
Message-ID: <455710.patch.7d9466e53a0b@nixpkgs.nixlore.dev>
In-Reply-To: <455710@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710/commits/7d9466e53a0bd4e70f11ac4f4999b67040430d4c
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbluray-full/package.nix | 8 --------
 pkgs/by-name/li/libbluray/package.nix      | 9 ++++++++-
 pkgs/top-level/all-packages.nix            | 2 ++
 3 files changed, 10 insertions(+), 9 deletions(-)
 delete mode 100644 pkgs/by-name/li/libbluray-full/package.nix

diff --git a/pkgs/by-name/li/libbluray-full/package.nix b/pkgs/by-name/li/libbluray-full/package.nix
deleted file mode 100644
index ee6459ee568b..000000000000
--- a/pkgs/by-name/li/libbluray-full/package.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{
-  callPackage,
-}:
-callPackage ../libbluray/package.nix {
-  withAACS = true;
-  withBDplus = true;
-  withJava = true;
-}
diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index 34e40ef20c62..8a4a77a4f974 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -71,9 +71,16 @@ stdenv.mkDerivation rec {
   };
 
   passthru = {
+    variants = {
+      full = callPackage ./package.nix {
+        withAACS = true;
+        withBDplus = true;
+        withJava = true;
+      };
+    };
     tests = {
       # Verify the "full" package when verifying changes to this package
-      full = callPackage ../libbluray-full/package.nix { };
+      full = passthru.variants.full;
     };
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0667cce2eda9..39587892f86c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7284,6 +7284,8 @@ with pkgs;
       }
   );
 
+  libbluray-full = libbluray.variants.full;
+
   mtrace = callPackage ../development/libraries/glibc/mtrace.nix { };
 
   # Provided by libc on Operating Systems that use the Extensible Linker Format.
