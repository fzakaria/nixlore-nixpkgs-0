From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elogind: 255.5 -> 255.27
Date: Thu, 06 Aug 2026 21:15:17 +0000
Message-ID: <549993.patch.19c4eb2dd7fa@nixpkgs.nixlore.dev>
In-Reply-To: <549993@nixpkgs.nixlore.dev>
References: <549993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549993/commits/19c4eb2dd7faae99111fbab65d29315b0183d9a2
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 ...musl_missing.h-includes-for-basename.patch | 121 ------------------
 ...ated-musl-hack-in-rlimit_nofile_safe.patch |  35 -----
 pkgs/by-name/el/elogind/package.nix           |  39 +-----
 3 files changed, 4 insertions(+), 191 deletions(-)
 delete mode 100644 pkgs/by-name/el/elogind/Add-missing-musl_missing.h-includes-for-basename.patch
 delete mode 100644 pkgs/by-name/el/elogind/Remove-outdated-musl-hack-in-rlimit_nofile_safe.patch

diff --git a/pkgs/by-name/el/elogind/Add-missing-musl_missing.h-includes-for-basename.patch b/pkgs/by-name/el/elogind/Add-missing-musl_missing.h-includes-for-basename.patch
deleted file mode 100644
index f20c19d32ef5..000000000000
--- a/pkgs/by-name/el/elogind/Add-missing-musl_missing.h-includes-for-basename.patch
+++ /dev/null
@@ -1,121 +0,0 @@
-From ae7ecfc9487756659077e126bfd296146125a59d Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Sun, 13 Oct 2024 18:03:47 +0200
-Subject: [PATCH] Add missing musl_missing.h includes for basename
-
-Link: https://github.com/elogind/elogind/pull/292
----
- src/basic/cgroup-util.c                     | 1 +
- src/libelogind/sd-bus/test-bus-watch-bind.c | 2 ++
- src/login/logind-inhibit.c                  | 2 ++
- src/login/logind-seat.c                     | 2 ++
- src/login/logind-session.c                  | 1 +
- src/test/test-fileio.c                      | 2 ++
- src/test/test-mountpoint-util.c             | 1 +
- src/test/test-path-util.c                   | 2 ++
- 8 files changed, 13 insertions(+)
-
-diff --git a/src/basic/cgroup-util.c b/src/basic/cgroup-util.c
-index 90cfeb570..c57fe54d0 100644
---- a/src/basic/cgroup-util.c
-+++ b/src/basic/cgroup-util.c
-@@ -40,6 +40,7 @@
- //#include "xattr-util.h"
- /// Additional includes needed by elogind
- #include "env-file.h"
-+#include "musl_missing.h"
- 
- static int cg_enumerate_items(const char *controller, const char *path, FILE **ret, const char *item) {
-         _cleanup_free_ char *fs = NULL;
-diff --git a/src/libelogind/sd-bus/test-bus-watch-bind.c b/src/libelogind/sd-bus/test-bus-watch-bind.c
-index d6938a7f0..3227c17d7 100644
---- a/src/libelogind/sd-bus/test-bus-watch-bind.c
-+++ b/src/libelogind/sd-bus/test-bus-watch-bind.c
-@@ -17,6 +17,8 @@
- #include "string-util.h"
- #include "tmpfile-util.h"
- #include "tests.h"
-+/// Additional includes needed by elogind
-+#include "musl_missing.h"
- 
- static int method_foobar(sd_bus_message *m, void *userdata, sd_bus_error *ret_error) {
-         log_info("Got Foobar() call.");
-diff --git a/src/login/logind-inhibit.c b/src/login/logind-inhibit.c
-index 86d1f84b3..4140f1aae 100644
---- a/src/login/logind-inhibit.c
-+++ b/src/login/logind-inhibit.c
-@@ -26,6 +26,8 @@
- #include "string-util.h"
- #include "tmpfile-util.h"
- #include "user-util.h"
-+/// Additional includes needed by elogind
-+#include "musl_missing.h"
- 
- static void inhibitor_remove_fifo(Inhibitor *i);
- 
-diff --git a/src/login/logind-seat.c b/src/login/logind-seat.c
-index bef542d94..f520562ad 100644
---- a/src/login/logind-seat.c
-+++ b/src/login/logind-seat.c
-@@ -24,6 +24,8 @@
- #include "string-util.h"
- #include "terminal-util.h"
- #include "tmpfile-util.h"
-+/// Additional includes needed by elogind
-+#include "musl_missing.h"
- 
- int seat_new(Seat** ret, Manager *m, const char *id) {
-         _cleanup_(seat_freep) Seat *s = NULL;
-diff --git a/src/login/logind-session.c b/src/login/logind-session.c
-index ea69c2e6c..90ddec899 100644
---- a/src/login/logind-session.c
-+++ b/src/login/logind-session.c
-@@ -42,6 +42,7 @@
- /// Additional includes needed by elogind
- #include "cgroup-setup.h"
- #include "extract-word.h"
-+#include "musl_missing.h"
- 
- #define RELEASE_USEC (20*USEC_PER_SEC)
- 
-diff --git a/src/test/test-fileio.c b/src/test/test-fileio.c
-index b9b82e7ff..db981bd41 100644
---- a/src/test/test-fileio.c
-+++ b/src/test/test-fileio.c
-@@ -25,6 +25,8 @@
- #include "strv.h"
- #include "tests.h"
- #include "tmpfile-util.h"
-+/// Additional includes needed by elogind
-+#include "musl_missing.h"
- 
- #if 0 /// elogind does not need load_/write_/merge_env_file()
- TEST(parse_env_file) {
-diff --git a/src/test/test-mountpoint-util.c b/src/test/test-mountpoint-util.c
-index de526100f..9d37ce77d 100644
---- a/src/test/test-mountpoint-util.c
-+++ b/src/test/test-mountpoint-util.c
-@@ -16,6 +16,7 @@
- #include "string-util.h"
- #include "tests.h"
- /// Addition includes needed by elogind
-+#include "musl_missing.h"
- #include "virt.h"
- #include "tmpfile-util.h"
- 
-diff --git a/src/test/test-path-util.c b/src/test/test-path-util.c
-index 76fda746a..1df305d30 100644
---- a/src/test/test-path-util.c
-+++ b/src/test/test-path-util.c
-@@ -16,6 +16,8 @@
- #include "strv.h"
- #include "tests.h"
- #include "tmpfile-util.h"
-+/// Additional includes needed by elogind
-+#include "musl_missing.h"
- 
- TEST(print_paths) {
-         log_info("DEFAULT_PATH=%s", DEFAULT_PATH);
--- 
-2.46.0
-
diff --git a/pkgs/by-name/el/elogind/Remove-outdated-musl-hack-in-rlimit_nofile_safe.patch b/pkgs/by-name/el/elogind/Remove-outdated-musl-hack-in-rlimit_nofile_safe.patch
deleted file mode 100644
index d7de78b4a6cd..000000000000
--- a/pkgs/by-name/el/elogind/Remove-outdated-musl-hack-in-rlimit_nofile_safe.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From 3a0181ab0fb6c40f613894e65009e148c6e652c9 Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Mon, 16 Sep 2024 10:24:08 +0200
-Subject: [PATCH] Remove outdated musl hack in rlimit_nofile_safe
-
-This was incorrect, because RLIM_FMT is not the format specifier for uintmax_t.
-
-Since 53e84063a ("Change RLIM_FMT to '%llu' for non-glibc builds (#269)"),
-RLIM_FMT is correct for musl, so there's no longer any need for this casting
-version.
-
-Link: https://github.com/elogind/elogind/pull/288
----
- src/basic/rlimit-util.c | 4 ----
- 1 file changed, 4 deletions(-)
-
-diff --git a/src/basic/rlimit-util.c b/src/basic/rlimit-util.c
-index 091c111df..59bdc35a0 100644
---- a/src/basic/rlimit-util.c
-+++ b/src/basic/rlimit-util.c
-@@ -428,11 +428,7 @@ int rlimit_nofile_safe(void) {
-         rl.rlim_max = MIN(rl.rlim_max, (rlim_t) read_nr_open());
-         rl.rlim_cur = MIN((rlim_t) FD_SETSIZE, rl.rlim_max);
-         if (setrlimit(RLIMIT_NOFILE, &rl) < 0)
--#ifdef __GLIBC__ /// To be compatible with musl-libc, elogind uses an (uintmax_t) cast.
-                 return log_debug_errno(errno, "Failed to lower RLIMIT_NOFILE's soft limit to " RLIM_FMT ": %m", rl.rlim_cur);
--#else // __GLIBC__
--                return log_debug_errno(errno, "Failed to lower RLIMIT_NOFILE's soft limit to " RLIM_FMT ": %m", (uintmax_t)rl.rlim_cur);
--#endif // __GLIBC__
- 
-         return 1;
- }
--- 
-2.45.2
-
diff --git a/pkgs/by-name/el/elogind/package.nix b/pkgs/by-name/el/elogind/package.nix
index d424a9e6350f..2353b50efeea 100644
--- a/pkgs/by-name/el/elogind/package.nix
+++ b/pkgs/by-name/el/elogind/package.nix
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "elogind";
-  version = "255.5";
+  version = "255.27";
 
   src = fetchFromGitHub {
     owner = "elogind";
     repo = "elogind";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4KZr/NiiGVwzdDROhiX3GEQTUyIGva6ezb+xC2U3bkg=";
+    hash = "sha256-zPKVD8gXgnjgquHgZ3F8VNIngGGN0i4lQckHokTqtP4=";
   };
 
   nativeBuildInputs = [
@@ -96,46 +96,15 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/chimera-linux/cports/raw/49d65fe38be815b9918a15ac2d2ff2b123fc559a/main/elogind/patches/strerror_r.patch";
       hash = "sha256-amqXP12mLtrkWuAURb3/aoQeeTSRYlYqL2q2zrKbhxk=";
     })
-    (fetchurl {
-      url = "https://github.com/chimera-linux/cports/raw/49d65fe38be815b9918a15ac2d2ff2b123fc559a/main/elogind/patches/strerror_r_1.patch";
-      hash = "sha256-tVUlmPValUPApqRX+Cqkzn7bkIILYSuCouvgRsdl9XE=";
-    })
     (fetchpatch {
       url = "https://github.com/chimera-linux/cports/raw/49d65fe38be815b9918a15ac2d2ff2b123fc559a/main/elogind/patches/xxx-musl-fixes.patch";
-      includes = [
-        "src/basic/missing_prctl.h"
-        "src/libelogind/sd-journal/journal-file.h"
-      ];
-      hash = "sha256-JYPB9AKbQpVgid5BhwBTvcebE5rxDFRMYhKRNS8KPTc=";
+      includes = [ "src/libelogind/sd-journal/journal-file.h" ];
+      hash = "sha256-3tNz0M8PNTxISDaLP5f3Ldy5z1a+F85P6NZWpGe71Nc=";
     })
     (fetchurl {
       url = "https://github.com/chimera-linux/cports/raw/49d65fe38be815b9918a15ac2d2ff2b123fc559a/main/elogind/patches/gshadow.patch";
       hash = "sha256-YBy1OeWD1EluLTeUvqUvZKyrZyoUbGg1mxwqG5+VNO0=";
     })
-    (fetchurl {
-      name = "FTW.patch";
-      url = "https://git.openembedded.org/openembedded-core/plain/meta/recipes-core/systemd/systemd/0005-add-missing-FTW_-macros-for-musl.patch?id=6bc5e3f3cd882c81c972dbd27aacc1ce00e5e59a";
-      hash = "sha256-SGvP0GT43vfyHxrmvl4AbsWQz8CPmNGyH001s3lTxng=";
-    })
-    (fetchurl {
-      name = "malloc_info.patch";
-      url = "https://git.openembedded.org/openembedded-core/plain/meta/recipes-core/systemd/systemd/0016-pass-correct-parameters-to-getdents64.patch?id=6bc5e3f3cd882c81c972dbd27aacc1ce00e5e59a";
-      hash = "sha256-8aOw+BTtl5Qta8aqLmliKSHEirTjp1xLM195EmBdEDI=";
-    })
-    (fetchpatch {
-      name = "malloc_trim.patch";
-      url = "https://git.openembedded.org/openembedded-core/plain/meta/recipes-core/systemd/systemd/0020-sd-event-Make-malloc_trim-conditional-on-glibc.patch?id=6bc5e3f3cd882c81c972dbd27aacc1ce00e5e59a";
-      stripLen = 3;
-      extraPrefix = [ "src/libelogind/" ];
-      hash = "sha256-rtSnCEK+frhnlwl/UW3YHxB8MUCAq48jEzQRURpxdXk=";
-    })
-    (fetchurl {
-      name = "malloc_info.patch";
-      url = "https://git.openembedded.org/openembedded-core/plain/meta/recipes-core/systemd/systemd/0021-shared-Do-not-use-malloc_info-on-musl.patch?id=6bc5e3f3cd882c81c972dbd27aacc1ce00e5e59a";
-      hash = "sha256-ZyOCmM5LcwJ7mHiZr0lQjV4G+XMxjhsUm7g7L3OzDDM=";
-    })
-    ./Add-missing-musl_missing.h-includes-for-basename.patch
-    ./Remove-outdated-musl-hack-in-rlimit_nofile_safe.patch
     ./errno-list-filter-out-EFSBADCRC-and-EFSCORRUPTED.patch
   ];
 
