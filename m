From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero: fix build by reviving Firefox 140
Date: Thu, 01 Oct 2026 12:20:55 +0000
Message-ID: <569006.patch.5987a28db731@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006/commits/5987a28db73162787f6dc5418a744633ea25c629
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This re-adds a local Firefox ESR 140 for Zotero, which strictly needs
this Firefox version for now. We patch around the glibc 2.41+ inclusion
bug noted in commit 8594a5e0d89f0c168872669ef00521b03f2912e1 and
discussed upstream at [1], and fix the checksums by just overwriting
them.
We keep the Firefox version local to Zotero to discourage users and to
keep required patches out of the generic build-mozilla-mach logic to not
pollute it.
To auoid people compiling Firefox from source, we also add it to
permittedInsecurePackages so Hydra builds it.

The in-development Zotero version 11 will add support for Firefox ESR 153,
at which point we can drop this code again.

[1] https://bugzilla.mozilla.org/show_bug.cgi?id=2030493

Assisted-by: Opencode + Claude Opus 5
Co-authored-by: Patrick <patrickdag@failmail.dev>
---
 .../firefox-140-glibc-2.41-compat.patch       | 51 ++++++++++++++++
 pkgs/by-name/zo/zotero/firefox-esr-140.nix    | 59 +++++++++++++++++++
 pkgs/by-name/zo/zotero/package.nix            |  8 ++-
 pkgs/top-level/release.nix                    |  1 +
 4 files changed, 116 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/zo/zotero/firefox-140-glibc-2.41-compat.patch
 create mode 100644 pkgs/by-name/zo/zotero/firefox-esr-140.nix

diff --git a/pkgs/by-name/zo/zotero/firefox-140-glibc-2.41-compat.patch b/pkgs/by-name/zo/zotero/firefox-140-glibc-2.41-compat.patch
new file mode 100644
index 000000000000..2ad72a9b1568
--- /dev/null
+++ b/pkgs/by-name/zo/zotero/firefox-140-glibc-2.41-compat.patch
@@ -0,0 +1,51 @@
+diff --git a/security/sandbox/chromium/sandbox/linux/system_headers/linux_seccomp.h b/security/sandbox/chromium/sandbox/linux/system_headers/linux_seccomp.h
+index a60fe2a..d6a8503 100644
+--- a/security/sandbox/chromium/sandbox/linux/system_headers/linux_seccomp.h
++++ b/security/sandbox/chromium/sandbox/linux/system_headers/linux_seccomp.h
+@@ -5,6 +5,8 @@
+ #ifndef SANDBOX_LINUX_SYSTEM_HEADERS_LINUX_SECCOMP_H_
+ #define SANDBOX_LINUX_SYSTEM_HEADERS_LINUX_SECCOMP_H_
+ 
++#include <signal.h>  // for SYS_SECCOMP
++
+ // The Seccomp2 kernel ABI is not part of older versions of glibc.
+ // As we can't break compilation with these versions of the library,
+ // we explicitly define all missing symbols.
+diff --git a/third_party/rust/glslopt/glsl-optimizer/include/c11/threads_posix.h b/third_party/rust/glslopt/glsl-optimizer/include/c11/threads_posix.h
+index 45cb607..5f22aca 100644
+--- a/third_party/rust/glslopt/glsl-optimizer/include/c11/threads_posix.h
++++ b/third_party/rust/glslopt/glsl-optimizer/include/c11/threads_posix.h
+@@ -51,7 +51,9 @@ Configuration macro:
+ #include <pthread.h>
+ 
+ /*---------------------------- macros ----------------------------*/
++#ifndef __once_flag_defined
+ #define ONCE_FLAG_INIT PTHREAD_ONCE_INIT
++#endif
+ #ifdef INIT_ONCE_STATIC_INIT
+ #define TSS_DTOR_ITERATIONS PTHREAD_DESTRUCTOR_ITERATIONS
+ #else
+@@ -66,7 +68,9 @@ typedef pthread_cond_t  cnd_t;
+ typedef pthread_t       thrd_t;
+ typedef pthread_key_t   tss_t;
+ typedef pthread_mutex_t mtx_t;
++#ifndef __once_flag_defined
+ typedef pthread_once_t  once_flag;
++#endif
+ 
+ 
+ /*
+@@ -90,11 +94,13 @@ impl_thrd_routine(void *p)
+ 
+ /*--------------- 7.25.2 Initialization functions ---------------*/
+ // 7.25.2.1
++#ifndef __once_flag_defined
+ static inline void
+ call_once(once_flag *flag, void (*func)(void))
+ {
+     pthread_once(flag, func);
+ }
++#endif
+ 
+ 
+ /*------------- 7.25.3 Condition variable functions -------------*/
diff --git a/pkgs/by-name/zo/zotero/firefox-esr-140.nix b/pkgs/by-name/zo/zotero/firefox-esr-140.nix
new file mode 100644
index 000000000000..708c7b40ff3c
--- /dev/null
+++ b/pkgs/by-name/zo/zotero/firefox-esr-140.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchurl,
+  buildMozillaMach,
+}:
+
+buildMozillaMach rec {
+  pname = "firefox";
+  version = "140.17.0esr";
+  applicationName = "Firefox ESR";
+  src = fetchurl {
+    url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
+    sha512 = "c569f4f1ecbadec4c24ab60af6c8ff03f6c1292e7b2446edca7cc6f5575bd8d98e3ee9efb9877eba98bdb15354a4c4260515f8c6fd9aa9d198b26722f60ae5f4";
+  };
+  extraPatches = [
+    # glibc >= 2.41 provides a native C11 <threads.h>, which clashes with the
+    # emulation vendored in glslopt, and no longer lets the sandbox redefine
+    # SYS_SECCOMP as a macro. Both are fixed upstream in Firefox >= 141.
+    # https://bugzilla.mozilla.org/show_bug.cgi?id=2030493
+    ./firefox-140-glibc-2.41-compat.patch
+  ];
+  extraPostPatch =
+    # ./140-glibc-2.41-compat.patch touches a vendored crate, so its checksum
+    # needs to be refreshed. The manifest is a single line of JSON, which is
+    # impractical to patch.
+    ''
+      substituteInPlace third_party/rust/glslopt/.cargo-checksum.json \
+        --replace-fail \
+          f8ad2b69fa472e332b50572c1b2dcc1c8a0fa783a1199aad245398d3df421b4b \
+          "$(sha256sum third_party/rust/glslopt/glsl-optimizer/include/c11/threads_posix.h | cut -d' ' -f1)"
+    '';
+
+  meta = {
+    changelog = "https://www.firefox.com/en-US/firefox/${lib.removeSuffix "esr" version}/releasenotes/";
+    description = "Web browser built from Firefox source tree";
+    homepage = "http://www.mozilla.com/en-US/firefox/";
+    knownVulnerabilities = [
+      "Firefox ESR 140 reached end-of-life on 2026-10-13 and receives no further security fixes"
+    ];
+    maintainers = with lib.maintainers; [ mynacol ];
+    platforms = lib.platforms.unix;
+    maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
+    license = lib.licenses.mpl20;
+    mainProgram = "firefox";
+    identifiers = {
+      cpeParts = {
+        product = "firefox";
+        sw_edition = "esr";
+        update = "*";
+        vendor = "mozilla";
+        version = lib.removeSuffix "esr" version;
+      };
+      purlParts = {
+        type = "generic";
+        spec = "firefox@${lib.removeSuffix "esr" version}";
+      };
+    };
+  };
+}
diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 696b04885d58..b2e629ff7de6 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   buildNpmPackage,
   darwin,
+  callPackage,
   nodejs_22,
   perl,
   python3,
@@ -15,7 +16,6 @@
   pkg-config,
   pango,
   giflib,
-  firefox-esr-153-unwrapped,
   makeDesktopItem,
   copyDesktopItems,
   libGL,
@@ -32,6 +32,8 @@ let
   # note-editor needs nodejs 22. Any newer version fails to build zotero's fork of @benrbray/prosemirror-math during npm install.
   nodejs = nodejs_22;
 
+  firefox = callPackage ./firefox-esr-140.nix { };
+
   pname = "zotero";
   version = "10.0.4";
 
@@ -253,10 +255,10 @@ buildNpmPackage (finalAttrs: {
       mkdir -p app/xulrunner/
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      cp -r "${firefox-esr-153-unwrapped}/Applications/Firefox ESR.app" app/xulrunner/Firefox.app
+      cp -r "${firefox}/Applications/Firefox ESR.app" app/xulrunner/Firefox.app
     ''
     + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      cp -r "${firefox-esr-153-unwrapped}/lib/firefox" "app/xulrunner/firefox-${stdenv.hostPlatform.parsed.kernel.name}-${
+      cp -r "${firefox}/lib/firefox" "app/xulrunner/firefox-${stdenv.hostPlatform.parsed.kernel.name}-${
         lib.replaceString "aarch64" "arm64" stdenv.hostPlatform.parsed.cpu.name
       }"
     ''
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index a6b22fba574e..b7b6f2f4681b 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -43,6 +43,7 @@
       # Exceptional unsafe packages that we still build and distribute,
       # so users choosing to allow don't have to rebuild them every time.
       permittedInsecurePackages = [
+        "firefox-unwrapped-140.17.0esr" # see PR #569006
         "olm-3.2.16" # see PR #347899
         "kanidm_1_8-1.8.6"
         "kanidmWithSecretProvisioning_1_8-1.8.6"
