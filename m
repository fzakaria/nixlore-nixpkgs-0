From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_31: Add tarball fetcher URL check patch
Date: Mon, 08 Dec 2025 17:33:02 +0000
Message-ID: <469049.patch.c90bc3ba0bea@nixpkgs.nixlore.dev>
In-Reply-To: <469049@nixpkgs.nixlore.dev>
References: <469049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469049/commits/c90bc3ba0bea0d07e22fe694115da139af0fd43b
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently appendPatches surfaced a latent bug with the tarball fetcher
where paths with special characters (here, a plus sign in the version
number) are not handled correctly. Add a patch for *that*.

Condition on !isLinux temporarily to avoid rebuilding NixOS tests.
---
 pkgs/tools/package-management/nix/default.nix | 19 +++++----
 .../patches/nix-2.31-tarball-decode-url.patch | 41 +++++++++++++++++++
 2 files changed, 53 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/patches/nix-2.31-tarball-decode-url.patch

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index feaa0ed0cf15..f91b32fc788b 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -178,13 +178,18 @@ lib.makeExtensible (
             hash = "sha256-NLGXPLjENLeKVOg3OZgHXZ+1x6sPIKq9FHH8pxbCrDI=";
           };
         }).appendPatches
-          [
-            (fetchpatch2 {
-              name = "nix-2.31-14240-sri-error-message.patch";
-              url = "https://github.com/NixOS/nix/commit/56751b1cd2c4700c71c545f2246adf602c97fdf5.patch";
-              hash = "sha256-CerSBAI+H2RqPp9jsCP0QIM2rZYx3yBZHVVUAztgc18=";
-            })
-          ];
+          (
+            [
+              (fetchpatch2 {
+                name = "nix-2.31-14240-sri-error-message.patch";
+                url = "https://github.com/NixOS/nix/commit/56751b1cd2c4700c71c545f2246adf602c97fdf5.patch";
+                hash = "sha256-CerSBAI+H2RqPp9jsCP0QIM2rZYx3yBZHVVUAztgc18=";
+              })
+            ]
+            # Condition on !isLinux to avoid rebuilding NixOS tests
+            # https://github.com/NixOS/nix/pull/14734
+            ++ lib.optional (!stdenv.hostPlatform.isLinux) ./patches/nix-2.31-tarball-decode-url.patch
+          );
 
       nix_2_31 = addTests "nix_2_31" self.nixComponents_2_31.nix-everything;
 
diff --git a/pkgs/tools/package-management/nix/patches/nix-2.31-tarball-decode-url.patch b/pkgs/tools/package-management/nix/patches/nix-2.31-tarball-decode-url.patch
new file mode 100644
index 000000000000..62ae312a3c4a
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/nix-2.31-tarball-decode-url.patch
@@ -0,0 +1,41 @@
+From 25abfbd465de48679a01397b4bafb0402f0d22a9 Mon Sep 17 00:00:00 2001
+From: dramforever <dramforever@live.com>
+Date: Tue, 9 Dec 2025 00:28:30 +0800
+Subject: [PATCH] libfetchers/tarball: Decode URL before checking existence
+
+If the URL has special characters, it would need to be decoded to get a
+file path.
+
+Fixes test failure with appendPatches and sandbox = false, where the
+version number and hence build directory name has a plus sign in the
+name.
+---
+ src/libfetchers/tarball.cc | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/src/libfetchers/tarball.cc b/src/libfetchers/tarball.cc
+index 309bbaf5a..99f6688d0 100644
+--- a/src/libfetchers/tarball.cc
++++ b/src/libfetchers/tarball.cc
+@@ -6,6 +6,7 @@
+ #include "nix/util/archive.hh"
+ #include "nix/util/tarfile.hh"
+ #include "nix/util/types.hh"
++#include "nix/util/url.hh"
+ #include "nix/fetchers/store-path-accessor.hh"
+ #include "nix/store/store-api.hh"
+ #include "nix/fetchers/git-utils.hh"
+@@ -114,8 +115,8 @@ static DownloadTarballResult downloadTarball_(
+     // Namely lets catch when the url is a local file path, but
+     // it is not in fact a tarball.
+     if (url.rfind("file://", 0) == 0) {
+-        // Remove "file://" prefix to get the local file path
+-        std::string localPath = url.substr(7);
++        // Remove "file://" prefix and decode to get the local file path
++        std::string localPath = percentDecode(url.substr(7));
+         if (!std::filesystem::exists(localPath)) {
+             throw Error("tarball '%s' does not exist.", localPath);
+         }
+-- 
+2.51.2
+
