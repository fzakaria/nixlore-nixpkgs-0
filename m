From: "Chris Hodapp" <chris@hodapp.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Code review comments
Date: Sun, 26 Oct 2025 03:39:24 +0000
Message-ID: <455710.patch.a0b8c3e88ab5@nixpkgs.nixlore.dev>
In-Reply-To: <455710@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710/commits/a0b8c3e88ab59a1af6870f56015f80049dbbc065
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbluray-full/package.nix |  6 ++++++
 pkgs/by-name/li/libbluray/package.nix      | 10 ++--------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 8 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/li/libbluray-full/package.nix

diff --git a/pkgs/by-name/li/libbluray-full/package.nix b/pkgs/by-name/li/libbluray-full/package.nix
new file mode 100644
index 000000000000..043d0f6ba7a0
--- /dev/null
+++ b/pkgs/by-name/li/libbluray-full/package.nix
@@ -0,0 +1,6 @@
+{libbluray}:
+libbluray.override {
+  withAACS = true;
+  withBDplus = true;
+  withJava = true;
+}
diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index 8a4a77a4f974..de3bae4c7cd6 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -19,6 +19,7 @@
   libxml2,
   withFonts ? true,
   freetype,
+  libbluray-full, # Used for tests
 }:
 
 # Info on how to use:
@@ -71,16 +72,9 @@ stdenv.mkDerivation rec {
   };
 
   passthru = {
-    variants = {
-      full = callPackage ./package.nix {
-        withAACS = true;
-        withBDplus = true;
-        withJava = true;
-      };
-    };
     tests = {
       # Verify the "full" package when verifying changes to this package
-      full = passthru.variants.full;
+      inherit libbluray-full;
     };
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39587892f86c..0667cce2eda9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7284,8 +7284,6 @@ with pkgs;
       }
   );
 
-  libbluray-full = libbluray.variants.full;
-
   mtrace = callPackage ../development/libraries/glibc/mtrace.nix { };
 
   # Provided by libc on Operating Systems that use the Extensible Linker Format.
