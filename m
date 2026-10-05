From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/wrappers: clean up now-unused bits
Date: Mon, 05 Oct 2026 16:31:14 +0000
Message-ID: <570566.patch.40873fa1f99d@nixpkgs.nixlore.dev>
In-Reply-To: <570566@nixpkgs.nixlore.dev>
References: <570566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566/commits/40873fa1f99d42534ae820f3d5fa364498a3af41
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix |  43 +---
 nixos/modules/security/wrappers/wrapper.c   | 221 --------------------
 nixos/modules/security/wrappers/wrapper.nix |  35 ----
 3 files changed, 1 insertion(+), 298 deletions(-)
 delete mode 100644 nixos/modules/security/wrappers/wrapper.c
 delete mode 100644 nixos/modules/security/wrappers/wrapper.nix

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 01123d49a781..801f862bec2a 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -12,35 +12,6 @@ let
 
   parentWrapperDir = dirOf wrapperDir;
 
-  # This is security-sensitive code, and glibc vulns happen from time to time.
-  # musl is security-focused and generally more minimal, so it's a better choice here.
-  # The dynamic linker is still a fairly complex piece of code, and the wrappers are
-  # quite small, so linking it statically is more appropriate.
-  securityWrapper =
-    sourceProg:
-    pkgs.pkgsStatic.callPackage ./wrapper.nix {
-      inherit sourceProg;
-
-      # glibc definitions of insecure environment variables
-      #
-      # We extract the single header file we need into its own derivation,
-      # so that we don't have to pull full glibc sources to build wrappers.
-      #
-      # They're taken from pkgs.glibc so that we don't have to keep as close
-      # an eye on glibc changes. Not every relevant variable is in this header,
-      # so we maintain a slightly stricter list in wrapper.c itself as well.
-      unsecvars = lib.overrideDerivation (pkgs.srcOnly pkgs.glibc) (
-        { name, ... }:
-        {
-          name = "${name}-unsecvars";
-          installPhase = ''
-            mkdir $out
-            cp sysdeps/generic/unsecvars.h $out
-          '';
-        }
-      );
-    };
-
   fileModeType =
     let
       # taken from the chmod(1) man page
@@ -51,7 +22,7 @@ let
     lib.types.strMatching mode // { description = "file mode string"; };
 
   wrapperType = lib.types.submodule (
-    { name, config, ... }:
+    { name, ... }:
     {
       options.enable = lib.mkOption {
         type = lib.types.bool;
@@ -300,18 +271,6 @@ in
       export PATH="${wrapperDir}:$PATH"
     '';
 
-    security.apparmor.includes = lib.mapAttrs' (
-      wrapName: wrap:
-      lib.nameValuePair "nixos/security.wrappers/${wrapName}" ''
-        include "${
-          pkgs.apparmorRulesFromClosure { name = "security.wrappers.${wrapName}"; } [
-            (securityWrapper wrap.source)
-          ]
-        }"
-        mrpx ${wrap.source},
-      ''
-    ) wrappers;
-
     systemd.mounts = [
       {
         where = parentWrapperDir;
diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
deleted file mode 100644
index c2fd8a02a193..000000000000
--- a/nixos/modules/security/wrappers/wrapper.c
+++ /dev/null
@@ -1,221 +0,0 @@
-#define _GNU_SOURCE
-#include <stdlib.h>
-#include <stdio.h>
-#include <string.h>
-#include <unistd.h>
-#include <stdnoreturn.h>
-#include <sys/types.h>
-#include <sys/stat.h>
-#include <sys/xattr.h>
-#include <fcntl.h>
-#include <dirent.h>
-#include <errno.h>
-#include <linux/capability.h>
-#include <sys/prctl.h>
-#include <limits.h>
-#include <stdint.h>
-#include <syscall.h>
-#include <byteswap.h>
-
-// imported from glibc
-#include "unsecvars.h"
-
-#ifndef SOURCE_PROG
-#error SOURCE_PROG should be defined via preprocessor commandline
-#endif
-
-// aborts when false, printing the failed expression
-#define ASSERT(expr) ((expr) ? (void) 0 : assert_failure(#expr))
-
-extern char **environ;
-
-// Wrapper debug variable name
-static char *wrapper_debug = "WRAPPER_DEBUG";
-
-#define CAP_SETPCAP 8
-
-#if __BYTE_ORDER == __BIG_ENDIAN
-#define LE32_TO_H(x) bswap_32(x)
-#else
-#define LE32_TO_H(x) (x)
-#endif
-
-static noreturn void assert_failure(const char *assertion) {
-    fprintf(stderr, "Assertion `%s` in NixOS's wrapper.c failed.\n", assertion);
-    fflush(stderr);
-    abort();
-}
-
-int get_last_cap(unsigned *last_cap) {
-    FILE* file = fopen("/proc/sys/kernel/cap_last_cap", "r");
-    if (file == NULL) {
-        int saved_errno = errno;
-        fprintf(stderr, "failed to open /proc/sys/kernel/cap_last_cap: %s\n", strerror(errno));
-        return -saved_errno;
-    }
-    int res = fscanf(file, "%u", last_cap);
-    if (res == EOF) {
-        int saved_errno = errno;
-        fprintf(stderr, "could not read number from /proc/sys/kernel/cap_last_cap: %s\n", strerror(errno));
-        return -saved_errno;
-    }
-    fclose(file);
-    return 0;
-}
-
-// Given the path to this program, fetch its configured capability set
-// (as set by `setcap ... /path/to/file`) and raise those capabilities
-// into the Ambient set.
-static int make_caps_ambient(const char *self_path) {
-    struct vfs_ns_cap_data data = {};
-    int r = getxattr(self_path, "security.capability", &data, sizeof(data));
-
-    if (r < 0) {
-        if (errno == ENODATA) {
-            // no capabilities set
-            return 0;
-        }
-        fprintf(stderr, "cannot get capabilities for %s: %s", self_path, strerror(errno));
-        return 1;
-    }
-
-    size_t size;
-    uint32_t version = LE32_TO_H(data.magic_etc) & VFS_CAP_REVISION_MASK;
-    switch (version) {
-        case VFS_CAP_REVISION_1:
-            size = VFS_CAP_U32_1;
-            break;
-        case VFS_CAP_REVISION_2:
-        case VFS_CAP_REVISION_3:
-            size = VFS_CAP_U32_3;
-            break;
-        default:
-            fprintf(stderr, "BUG! Unsupported capability version 0x%x on %s. Report to NixOS bugtracker\n", version, self_path);
-            return 1;
-    }
-
-    const struct __user_cap_header_struct header = {
-      .version = _LINUX_CAPABILITY_VERSION_3,
-      .pid = getpid(),
-    };
-    struct __user_cap_data_struct user_data[2] = {};
-
-    for (size_t i = 0; i < size; i++) {
-        // merge inheritable & permitted into one
-        user_data[i].permitted = user_data[i].inheritable =
-            LE32_TO_H(data.data[i].inheritable) | LE32_TO_H(data.data[i].permitted);
-    }
-
-    if (syscall(SYS_capset, &header, &user_data) < 0) {
-        fprintf(stderr, "failed to inherit capabilities: %s", strerror(errno));
-        return 1;
-    }
-    unsigned last_cap;
-    r = get_last_cap(&last_cap);
-    if (r < 0) {
-        return 1;
-    }
-    uint64_t set = user_data[0].permitted | (uint64_t)user_data[1].permitted << 32;
-    for (unsigned cap = 0; cap <= last_cap; cap++) {
-        if (!(set & (1ULL << cap))) {
-            continue;
-        }
-
-        // Check for the cap_setpcap capability, we set this on the
-        // wrapper so it can elevate the capabilities to the Ambient
-        // set but we do not want to propagate it down into the
-        // wrapped program.
-        //
-        // TODO: what happens if that's the behavior you want
-        // though???? I'm preferring a strict vs. loose policy here.
-        if (cap == CAP_SETPCAP) {
-            if(getenv(wrapper_debug)) {
-                fprintf(stderr, "cap_setpcap in set, skipping it\n");
-            }
-            continue;
-        }
-        if (prctl(PR_CAP_AMBIENT, PR_CAP_AMBIENT_RAISE, (unsigned long) cap, 0, 0)) {
-            fprintf(stderr, "cannot raise the capability %d into the ambient set: %s\n", cap, strerror(errno));
-            return 1;
-        }
-        if (getenv(wrapper_debug)) {
-            fprintf(stderr, "raised %d into the ambient capability set\n", cap);
-        }
-    }
-
-    return 0;
-}
-
-// These are environment variable aliases for glibc tunables.
-// This list shouldn't grow further, since this is a legacy mechanism.
-// Any future tunables are expected to only be accessible through GLIBC_TUNABLES.
-//
-// They are not included in the glibc-provided UNSECURE_ENVVARS list,
-// since any SUID executable ignores them. This wrapper also serves
-// executables that are merely granted ambient capabilities, rather than
-// being SUID, and hence don't run in secure mode. We'd like them to
-// defend those in depth as well, so we clear these explicitly.
-//
-// Except for MALLOC_CHECK_ (which is marked SXID_ERASE), these are all
-// marked SXID_IGNORE (ignored in secure mode), so even the glibc version
-// of this wrapper would leave them intact.
-#define UNSECURE_ENVVARS_TUNABLES \
-    "MALLOC_CHECK_\0" \
-    "MALLOC_TOP_PAD_\0" \
-    "MALLOC_PERTURB_\0" \
-    "MALLOC_MMAP_THRESHOLD_\0" \
-    "MALLOC_TRIM_THRESHOLD_\0" \
-    "MALLOC_MMAP_MAX_\0" \
-    "MALLOC_ARENA_MAX\0" \
-    "MALLOC_ARENA_TEST\0"
-
-int main(int argc, char **argv) {
-    int debug = getenv(wrapper_debug) != NULL;
-
-    // Drop insecure environment variables explicitly
-    //
-    // glibc does this automatically in SUID binaries, but we'd like to cover this:
-    //
-    //  a) before it gets to glibc
-    //  b) in binaries that are only granted ambient capabilities by the wrapper,
-    //     but don't run with an altered effective UID/GID, nor directly gain
-    //     capabilities themselves, and thus don't run in secure mode.
-    //
-    // We're using musl, which doesn't drop environment variables in secure mode,
-    // and we'd also like glibc-specific variables to be covered.
-    //
-    // If we don't explicitly unset them, it's quite easy to just set LD_PRELOAD,
-    // have it passed through to the wrapped program, and gain privileges.
-    for (char *unsec = UNSECURE_ENVVARS_TUNABLES UNSECURE_ENVVARS; *unsec; unsec = strchr(unsec, 0) + 1) {
-        if (debug) {
-            fprintf(stderr, "unsetting %s\n", unsec);
-        }
-        unsetenv(unsec);
-    }
-
-    // Read the capabilities set on the wrapper and raise them in to
-    // the ambient set so the program we're wrapping receives the
-    // capabilities too!
-    if (make_caps_ambient("/proc/self/exe") != 0) {
-        return 1;
-    }
-
-    char *replacement_argv[2] = {SOURCE_PROG, NULL};
-    char *old_argv0;
-    // Replace untrusted or missing argv[0] by the wrapped program path.
-    // This mitigates vulnerabilities caused by incorrect handling in privileged code.
-    if (argv[0]) {
-        old_argv0 = argv[0];
-        argv[0] = SOURCE_PROG;
-    } else {
-        old_argv0 = "«nullptr»";
-        argv = replacement_argv;
-    }
-
-    execve(SOURCE_PROG, argv, environ);
-
-    fprintf(stderr, "%s: cannot run `%s': %s\n",
-        old_argv0, SOURCE_PROG, strerror(errno));
-
-    return 1;
-}
diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
deleted file mode 100644
index 1d809ab6c9da..000000000000
--- a/nixos/modules/security/wrappers/wrapper.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  stdenv,
-  unsecvars,
-  linuxHeaders,
-  sourceProg,
-  debug ? false,
-}:
-# For testing:
-# $ nix-build -E 'with import <nixpkgs> {}; pkgs.callPackage ./wrapper.nix { sourceProg = "${pkgs.hello}/bin/hello"; debug = true; }'
-stdenv.mkDerivation {
-  name = "security-wrapper-${baseNameOf sourceProg}";
-  buildInputs = [ linuxHeaders ];
-  dontUnpack = true;
-  CFLAGS = [
-    ''-DSOURCE_PROG="${sourceProg}"''
-  ]
-  ++ (
-    if debug then
-      [
-        "-Werror"
-        "-Og"
-        "-g"
-      ]
-    else
-      [
-        "-Wall"
-        "-O2"
-      ]
-  );
-  dontStrip = debug;
-  installPhase = ''
-    mkdir -p $out/bin
-    $CC $CFLAGS ${./wrapper.c} -I${unsecvars} -o $out/bin/security-wrapper
-  '';
-}
