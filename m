From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seq24: drop
Date: Tue, 04 Aug 2026 02:12:54 +0000
Message-ID: <549006.patch.ea3185703f2c@nixpkgs.nixlore.dev>
In-Reply-To: <549006@nixpkgs.nixlore.dev>
References: <549006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549006/commits/ea3185703f2c31617d58688ddc3bef84426bd04f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seq24 has not been touched upstream for over a decade (since February
2016). it also depends on GTK 2, which is long deprecated and being
removed from Nixpkgs. additionally, it is hosted on the Bazaar service
at Launchpad, which is going away. all things considered, it seems very
unlikely that this situation will change, so we drop it.
---
 .../by-name/se/seq24/mutex_no_nameclash.patch | 58 -------------------
 pkgs/by-name/se/seq24/package.nix             | 37 ------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 95 deletions(-)
 delete mode 100644 pkgs/by-name/se/seq24/mutex_no_nameclash.patch
 delete mode 100644 pkgs/by-name/se/seq24/package.nix

diff --git a/pkgs/by-name/se/seq24/mutex_no_nameclash.patch b/pkgs/by-name/se/seq24/mutex_no_nameclash.patch
deleted file mode 100644
index dd82b1b0e09f..000000000000
--- a/pkgs/by-name/se/seq24/mutex_no_nameclash.patch
+++ /dev/null
@@ -1,58 +0,0 @@
---- a/src/mutex.cpp
-+++ b/src/mutex.cpp
-@@ -20,23 +20,23 @@
- 
- #include "mutex.h"
- 
--const pthread_mutex_t mutex::recmutex = PTHREAD_RECURSIVE_MUTEX_INITIALIZER_NP;
-+const pthread_mutex_t mutex_no_nameclash::recmutex = PTHREAD_RECURSIVE_MUTEX_INITIALIZER_NP;
- const pthread_cond_t condition_var::cond  = PTHREAD_COND_INITIALIZER;
- 
--mutex::mutex( )
-+mutex_no_nameclash::mutex_no_nameclash( )
- {
-     m_mutex_lock = recmutex;
- }
- 
- void
--mutex::lock( )
-+mutex_no_nameclash::lock( )
- {
-     pthread_mutex_lock( &m_mutex_lock );
- }
- 
- 
- void
--mutex::unlock( )
-+mutex_no_nameclash::unlock( )
- {
-     pthread_mutex_unlock( &m_mutex_lock );
- }
---- a/src/mutex.h
-+++ b/src/mutex.h
-@@ -24,7 +24,7 @@
- 
- #include <pthread.h>
- 
--class mutex {
-+class mutex_no_nameclash {
- 
- private:
- 
-@@ -37,14 +37,14 @@
- 
- public:
- 
--    mutex();
-+    mutex_no_nameclash();
- 
-     void lock();
-     void unlock();
- 
- };
- 
--class condition_var : public mutex {
-+class condition_var : public mutex_no_nameclash {
- 
- private:
- 
diff --git a/pkgs/by-name/se/seq24/package.nix b/pkgs/by-name/se/seq24/package.nix
deleted file mode 100644
index 0295457c6d77..000000000000
--- a/pkgs/by-name/se/seq24/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  alsa-lib,
-  gtkmm2,
-  libjack2,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "seq24";
-  version = "0.9.3";
-
-  src = fetchurl {
-    url = "https://launchpad.net/seq24/trunk/${finalAttrs.version}/+download/seq24-${finalAttrs.version}.tar.gz";
-    sha256 = "1qpyb7355s21sgy6gibkybxpzx4ikha57a8w644lca6qy9mhcwi3";
-  };
-
-  patches = [ ./mutex_no_nameclash.patch ];
-
-  buildInputs = [
-    alsa-lib
-    gtkmm2
-    libjack2
-  ];
-  nativeBuildInputs = [ pkg-config ];
-
-  meta = {
-    description = "Minimal loop based midi sequencer";
-    homepage = "http://www.filter24.org/seq24";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-    mainProgram = "seq24";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9c389502b95d..8a576328bdb6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2148,6 +2148,7 @@ mapAliases {
   securefs = throw "'securefs' has been removed as it depends on fuse2"; # Added 2026-05-05
   semantik = throw "'semantik' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   semiphemeral = throw "'semiphemeral' has been removed as it is archived upstream"; # Added 2025-11-06
+  seq24 = throw "'seq24' has been removed as it was unmaintained upsteam and depended on the deprecated GTK 2 engine."; # Added 2026-08-03
   sequoia = throw "'sequoia' has been renamed to/replaced by 'sequoia-sq'"; # Converted to throw 2025-10-27
   sequoia-sqop = sequoia-sop; # Added 2026-01-23
   serverless = throw "'serverless' has been removed because version 3.x is unmaintained upstream and vulnerable, and version 4.x lacks a suitable binary or source download."; # Added 2025-11-22
