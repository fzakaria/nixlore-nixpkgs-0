From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mono4: remove
Date: Tue, 26 Aug 2025 03:09:08 +0000
Message-ID: <436991.patch.3f44f9831274@nixpkgs.nixlore.dev>
In-Reply-To: <436991@nixpkgs.nixlore.dev>
References: <436991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436991/commits/3f44f9831274a309051535d7a1617754bd158824
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md          |  2 +-
 pkgs/development/compilers/mono/4.nix         | 23 -------------------
 .../compilers/mono/mono4-glibc.patch          | 12 ----------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 5 files changed, 2 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/compilers/mono/4.nix
 delete mode 100644 pkgs/development/compilers/mono/mono4-glibc.patch

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index e414ac7995b3..9690370639b4 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -18,7 +18,7 @@
 
 - The minimum version of Nix required to evaluate Nixpkgs has been raised from 2.3 to 2.18.
 
-- `mono5` has been removed. Use `mono6` or `mono` instead.
+- `mono4` and `mono5` have been removed. Use `mono6` or `mono` instead.
 
 - The `offrss` package was removed due to lack of upstream maintenance since 2012. It's recommended for users to migrate to another RSS reader
 
diff --git a/pkgs/development/compilers/mono/4.nix b/pkgs/development/compilers/mono/4.nix
deleted file mode 100644
index 5d8c6052ef17..000000000000
--- a/pkgs/development/compilers/mono/4.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  callPackage,
-  stdenv,
-  lib,
-  fetchurl,
-}:
-
-callPackage ./generic.nix rec {
-  version = "4.8.1.0";
-  enableParallelBuilding = false; # #32386, https://hydra.nixos.org/build/65600645
-  extraPatches = lib.optionals stdenv.hostPlatform.isLinux [ ./mono4-glibc.patch ];
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=implicit-function-declaration"
-    "-Wno-error=implicit-int"
-    "-Wno-error=incompatible-pointer-types"
-    "-Wno-error=int-conversion"
-    "-Wno-error=return-mismatch"
-  ];
-  src = fetchurl {
-    url = "https://download.mono-project.com/sources/mono/mono-${version}.tar.bz2";
-    sha256 = "1vyvp2g28ihcgxgxr8nhzyzdmzicsh5djzk8dk1hj5p5f2k3ijqq";
-  };
-}
diff --git a/pkgs/development/compilers/mono/mono4-glibc.patch b/pkgs/development/compilers/mono/mono4-glibc.patch
deleted file mode 100644
index 07d5f03f90b8..000000000000
--- a/pkgs/development/compilers/mono/mono4-glibc.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/mono/io-layer/processes.c b/mono/io-layer/processes.c
-index 53c271a4..84bd3252 100644
---- a/mono/io-layer/processes.c
-+++ b/mono/io-layer/processes.c
-@@ -19,6 +19,7 @@
- #include <errno.h>
- #include <sys/types.h>
- #include <sys/stat.h>
-+#include <sys/sysmacros.h>
- #include <unistd.h>
- #ifdef HAVE_SIGNAL_H
- #include <signal.h>
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4e0255d32e2a..2aec118fd0a3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1564,6 +1564,7 @@ mapAliases {
   mod_pkcs12 = throw "'mod_pkcs12' has been renamed to/replaced by 'apacheHttpdPackages.mod_pkcs12'"; # Converted to throw 2024-10-17
   mod_timestamp = throw "'mod_timestamp' has been renamed to/replaced by 'apacheHttpdPackages.mod_timestamp'"; # Converted to throw 2024-10-17
   mono-addins = throw "mono-addins has been removed due to its dependency on the removed mono4. Consider alternative frameworks or migrate to newer .NET technologies."; # Added 2025-08-25
+  mono4 = mono6; # Added 2025-08-25
   mono5 = mono6; # Added 2025-08-25
   monero = throw "'monero' has been renamed to/replaced by 'monero-cli'"; # Converted to throw 2024-10-17
   mongodb-4_4 = throw "mongodb-4_4 has been removed, it's end of life since April 2024"; # Added 2024-04-11
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e081c6a11d58..12684a40068b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5572,8 +5572,6 @@ with pkgs;
 
   mono = mono6;
 
-  mono4 = lowPrio (callPackage ../development/compilers/mono/4.nix { });
-
   mono6 = callPackage ../development/compilers/mono/6.nix { };
 
   mozart2 = callPackage ../development/compilers/mozart {
