From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcbuild: 0.1.1-unstable-2019-11-20 -> 0.2.1, move to a maintained fork
Date: Sat, 16 May 2026 14:26:52 +0000
Message-ID: <520945.patch.9a6e66ec1e89@nixpkgs.nixlore.dev>
In-Reply-To: <520945@nixpkgs.nixlore.dev>
References: <520945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520945/commits/9a6e66ec1e8938d0f7e6d54c83c13ea00d5be427
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcbuild/package.nix           |  69 +++------
 .../patches/fix-interactive-apps.patch        | 141 ------------------
 .../patches/fix-no-home-directory-crash.patch |  39 -----
 .../by-name/xc/xcbuild/patches/includes.patch |  10 --
 4 files changed, 23 insertions(+), 236 deletions(-)
 delete mode 100644 pkgs/by-name/xc/xcbuild/patches/fix-interactive-apps.patch
 delete mode 100644 pkgs/by-name/xc/xcbuild/patches/fix-no-home-directory-crash.patch
 delete mode 100644 pkgs/by-name/xc/xcbuild/patches/includes.patch

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index 5515b87c117f..9f0225c36384 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -66,25 +66,19 @@ stdenv'.mkDerivation (finalAttrs: {
     "xcrun"
   ];
 
-  version = "0.1.1-unstable-2019-11-20";
+  version = "0.2.1";
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "viraptor";
     repo = "xcbuild";
-    rev = "dbaee552d2f13640773eb1ad3c79c0d2aca7229c";
-    hash = "sha256-7mvSuRCWU/LlIBdmnC59F4SSzJPEcQhlmEK13PNe1xc=";
+    tag = finalAttrs.version;
+    hash = "sha256-xOcDaChNji8Z/WlzCcAqYQtzOk1BETr6MKs6uRf+/hg=";
   };
 
   patches = [
-    # Add missing header for `abort`
-    ./patches/includes.patch
     # Prevent xcrun from recursively invoking itself but still find native toolchain binaries
     ./patches/Use-system-toolchain-for-usr-bin.patch
     # Suppress warnings due to newer SDKs with unknown keys
     ./patches/Suppress-unknown-key-warnings.patch
-    # Don't pipe stdout / stderr of processes launched by xcrun
-    ./patches/fix-interactive-apps.patch
-    # Fallback to $HOME and correctly handle missing home directories
-    ./patches/fix-no-home-directory-crash.patch
   ];
 
   prePatch = ''
@@ -93,44 +87,27 @@ stdenv'.mkDerivation (finalAttrs: {
     cp -r --no-preserve=all ${linenoise} ThirdParty/linenoise
   '';
 
-  postPatch = ''
-    substituteInPlace Libraries/pbxbuild/Sources/Tool/TouchResolver.cpp \
-      --replace-fail "/usr/bin/touch" "touch"
-    substituteInPlace Libraries/pbxbuild/Sources/Tool/MakeDirectoryResolver.cpp \
-      --replace-fail "/bin/mkdir" "mkdir"
-    substituteInPlace Libraries/pbxbuild/Sources/Tool/SymlinkResolver.cpp \
-      --replace-fail "/bin/ln" "ln"
-    substituteInPlace Libraries/pbxbuild/Sources/Tool/ScriptResolver.cpp \
-      --replace-fail "/bin/sh" "sh"
-  ''
-  + lib.optionalString (!stdenv'.hostPlatform.isDarwin) ''
-    # Fix build on gcc-13 due to missing includes
-    sed -e '1i #include <cstdint>' -i \
-      Libraries/libutil/Headers/libutil/Permissions.h \
-      Libraries/pbxbuild/Headers/pbxbuild/Tool/AuxiliaryFile.h \
-      Libraries/pbxbuild/Headers/pbxbuild/Tool/Invocation.h
-
-    # Avoid a glibc >= 2.25 deprecation warning that gets fatal via -Werror.
-    sed 1i'#include <sys/sysmacros.h>' \
-      -i Libraries/xcassets/Headers/xcassets/Slot/SystemVersion.h
-  ''
-  + lib.optionalString stdenv'.hostPlatform.isDarwin ''
-    # Apple Open Sourced LZFSE, but not libcompression, and it isn't
-    # part of an impure framework we can add
-    substituteInPlace Libraries/libcar/Sources/Rendition.cpp \
-      --replace "#if HAVE_LIBCOMPRESSION" "#if 0"
-  '';
+  postPatch =
+    lib.optionalString (!stdenv'.hostPlatform.isDarwin) ''
+      # Fix build on gcc-13 due to missing includes
+      sed -e '1i #include <cstdint>' -i \
+        Libraries/libutil/Headers/libutil/Permissions.h \
+        Libraries/pbxbuild/Headers/pbxbuild/Tool/AuxiliaryFile.h \
+        Libraries/pbxbuild/Headers/pbxbuild/Tool/Invocation.h
+
+      # Avoid a glibc >= 2.25 deprecation warning that gets fatal via -Werror.
+      sed 1i'#include <sys/sysmacros.h>' \
+        -i Libraries/xcassets/Headers/xcassets/Slot/SystemVersion.h
+    ''
+    + lib.optionalString stdenv'.hostPlatform.isDarwin ''
+      # Apple Open Sourced LZFSE, but not libcompression, and it isn't
+      # part of an impure framework we can add
+      substituteInPlace Libraries/libcar/Sources/Rendition.cpp \
+        --replace "#if HAVE_LIBCOMPRESSION" "#if 0"
+    '';
 
   strictDeps = true;
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error";
-
-  # CMake 4 dropped support of versions lower than 3.5, and versions
-  # lower than 3.10 are deprecated.
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
-  ];
-
   nativeBuildInputs = [
     cmake
     makeBinaryWrapper
@@ -168,7 +145,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Xcode-compatible build tool";
-    homepage = "https://github.com/facebook/xcbuild";
+    homepage = "https://github.com/viraptor/xcbuild";
     license = with lib.licenses; [
       bsd2
       bsd3
diff --git a/pkgs/by-name/xc/xcbuild/patches/fix-interactive-apps.patch b/pkgs/by-name/xc/xcbuild/patches/fix-interactive-apps.patch
deleted file mode 100644
index d1533e0b87b1..000000000000
--- a/pkgs/by-name/xc/xcbuild/patches/fix-interactive-apps.patch
+++ /dev/null
@@ -1,141 +0,0 @@
-diff --git a/Libraries/process/Headers/process/DefaultLauncher.h b/Libraries/process/Headers/process/DefaultLauncher.h
-index cee6e145..698ffe84 100644
---- a/Libraries/process/Headers/process/DefaultLauncher.h
-+++ b/Libraries/process/Headers/process/DefaultLauncher.h
-@@ -20,11 +20,14 @@ namespace process {
-  */
- class DefaultLauncher : public Launcher {
- public:
--    DefaultLauncher();
-+    DefaultLauncher(bool sync_output);
-     ~DefaultLauncher();
- 
- public:
-     virtual ext::optional<int> launch(libutil::Filesystem *filesystem, Context const *context);
-+
-+private:
-+    bool sync_output_;
- };
- 
- }
-diff --git a/Libraries/process/Sources/DefaultLauncher.cpp b/Libraries/process/Sources/DefaultLauncher.cpp
-index a7f14e1a..e9aaf330 100644
---- a/Libraries/process/Sources/DefaultLauncher.cpp
-+++ b/Libraries/process/Sources/DefaultLauncher.cpp
-@@ -91,9 +91,18 @@ EscapedToken(const WideString &token)
- }
- #endif
- 
-+namespace {
-+    enum class PipeStatus {
-+        UNUSED,
-+        CREATED,
-+        ERROR
-+    };
-+}
-+
- DefaultLauncher::
--DefaultLauncher() :
--    Launcher()
-+DefaultLauncher(bool sync_output) :
-+    Launcher(),
-+    sync_output_{sync_output}
- {
- }
- 
-@@ -199,10 +208,14 @@ launch(Filesystem *filesystem, Context const *context)
- 
-     /* Setup parent-child stdout/stderr pipe. */
-     int pfd[2];
--    bool pipe_setup_success = true;
--    if (pipe(pfd) == -1) {
--        ::perror("pipe");
--        pipe_setup_success = false;
-+    PipeStatus pipe_status = PipeStatus::UNUSED;
-+    if (sync_output_) {
-+        if (pipe(pfd) == -1) {
-+            ::perror("pipe");
-+            pipe_status = PipeStatus::ERROR;
-+        } else {
-+            pipe_status = PipeStatus::CREATED;
-+        }
-     }
- 
-     /*
-@@ -214,22 +227,25 @@ launch(Filesystem *filesystem, Context const *context)
-         return ext::nullopt;
-     } else if (pid == 0) {
-         /* Fork succeeded, new process. */
--        if (pipe_setup_success) {
--            /* Setup pipe to parent, redirecting both stdout and stderr */
--            dup2(pfd[1], STDOUT_FILENO);
--            dup2(pfd[1], STDERR_FILENO);
--            close(pfd[0]);
--            close(pfd[1]);
--        } else {
--            /* No parent-child pipe setup, just ignore outputs from child */
--            int nullfd = open("/dev/null", O_WRONLY);
--            if (nullfd == -1) {
--                ::perror("open");
--                ::_exit(1);
--            }
--            dup2(nullfd, STDOUT_FILENO);
--            dup2(nullfd, STDERR_FILENO);
--            close(nullfd);
-+        switch (pipe_status) {
-+            case PipeStatus::CREATED:
-+                /* Setup pipe to parent, redirecting both stdout and stderr */
-+                dup2(pfd[1], STDOUT_FILENO);
-+                dup2(pfd[1], STDERR_FILENO);
-+                close(pfd[0]);
-+                close(pfd[1]);
-+                break;
-+            case PipeStatus::ERROR:
-+                /* No parent-child pipe setup, just ignore outputs from child */
-+                int nullfd = open("/dev/null", O_WRONLY);
-+                if (nullfd == -1) {
-+                    ::perror("open");
-+                    ::_exit(1);
-+                }
-+                dup2(nullfd, STDOUT_FILENO);
-+                dup2(nullfd, STDERR_FILENO);
-+                close(nullfd);
-+                break;
-         }
- 
-         if (::chdir(cDirectory) == -1) {
-@@ -243,7 +259,7 @@ launch(Filesystem *filesystem, Context const *context)
-         return ext::nullopt;
-     } else {
-         /* Fork succeeded, existing process. */
--        if (pipe_setup_success) {
-+        if (pipe_status == PipeStatus::CREATED) {
-             close(pfd[1]);
-             /* Read child's stdout/stderr through pipe, and output stdout */
-             while (true) {
-diff --git a/Libraries/xcdriver/Tools/xcbuild.cpp b/Libraries/xcdriver/Tools/xcbuild.cpp
-index 3a1baadc..c9340ff5 100644
---- a/Libraries/xcdriver/Tools/xcbuild.cpp
-+++ b/Libraries/xcdriver/Tools/xcbuild.cpp
-@@ -19,7 +19,7 @@ main(int argc, char **argv)
- {
-     DefaultFilesystem filesystem = DefaultFilesystem();
-     process::DefaultContext processContext = process::DefaultContext();
--    process::DefaultLauncher processLauncher = process::DefaultLauncher();
-+    process::DefaultLauncher processLauncher = process::DefaultLauncher(true);
-     process::DefaultUser user = process::DefaultUser();
-     return xcdriver::Driver::Run(&user, &processContext, &processLauncher, &filesystem);
- }
-diff --git a/Libraries/xcsdk/Tools/xcrun.cpp b/Libraries/xcsdk/Tools/xcrun.cpp
-index 9d6d4576..c177b273 100644
---- a/Libraries/xcsdk/Tools/xcrun.cpp
-+++ b/Libraries/xcsdk/Tools/xcrun.cpp
-@@ -469,7 +469,7 @@ main(int argc, char **argv)
- {
-     DefaultFilesystem filesystem = DefaultFilesystem();
-     process::DefaultContext processContext = process::DefaultContext();
--    process::DefaultLauncher processLauncher = process::DefaultLauncher();
-+    process::DefaultLauncher processLauncher = process::DefaultLauncher(false);
-     process::DefaultUser user = process::DefaultUser();
-     return Run(&filesystem, &user, &processContext, &processLauncher);
- }
diff --git a/pkgs/by-name/xc/xcbuild/patches/fix-no-home-directory-crash.patch b/pkgs/by-name/xc/xcbuild/patches/fix-no-home-directory-crash.patch
deleted file mode 100644
index a4f580045bc5..000000000000
--- a/pkgs/by-name/xc/xcbuild/patches/fix-no-home-directory-crash.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 4da8e2e3e91aa1a92db95c33a62e1e76525e40cc Mon Sep 17 00:00:00 2001
-From: andre4ik3 <andre4ik3@fastmail.com>
-Date: Fri, 15 Aug 2025 09:39:33 +0000
-Subject: [PATCH] Fix crash when no home directory is set
-
----
- Libraries/process/Sources/DefaultUser.cpp | 15 +++++++++++----
- 1 file changed, 11 insertions(+), 4 deletions(-)
-
-diff --git a/Libraries/process/Sources/DefaultUser.cpp b/Libraries/process/Sources/DefaultUser.cpp
-index 54e464e0..466e63cd 100644
---- a/Libraries/process/Sources/DefaultUser.cpp
-+++ b/Libraries/process/Sources/DefaultUser.cpp
-@@ -269,11 +269,18 @@ userHomeDirectory() const
-     CloseHandle(process);
-     return WideStringToString(buffer);
- #else
--    char *home = ::getpwuid(::getuid())->pw_dir;
--    if (home != nullptr) {
-+    if (struct passwd const *pw = ::getpwuid(::getuid())) {
-+        if (pw->pw_name != nullptr) {
-+            return std::string(pw->pw_dir);
-+        }
-+    }
-+
-+    // Fallback to $HOME if no home is set
-+    const char* home = std::getenv("HOME");
-+    if (home && *home) {
-         return std::string(home);
--    } else {
--        return ext::nullopt;
-     }
-+
-+    return ext::nullopt;
- #endif
- }
--- 
-2.50.1
-
diff --git a/pkgs/by-name/xc/xcbuild/patches/includes.patch b/pkgs/by-name/xc/xcbuild/patches/includes.patch
deleted file mode 100644
index 7a05a33eb678..000000000000
--- a/pkgs/by-name/xc/xcbuild/patches/includes.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/Libraries/plist/Sources/Format/Encoding.cpp
-+++ b/Libraries/plist/Sources/Format/Encoding.cpp
-@@ -11,6 +11,7 @@
- #include <plist/Format/unicode.h>
- 
- #include <cassert>
-+#include <cstdlib> /* abort() */
- 
- #if defined(__linux__)
- #include <endian.h>
