From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swift-corelibs-foundation: fix NixOS crash
Date: Tue, 10 Nov 2026 14:24:02 +0000
Message-ID: <586142.patch.f19ee3e14bc6@nixpkgs.nixlore.dev>
In-Reply-To: <586142@nixpkgs.nixlore.dev>
References: <586142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586142/commits/f19ee3e14bc65d777dd46a70b1e7224a99ecfc3d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Foundation makes assumptions about the location of the timezone database
that aren’t true on NixOS. This was found due to a SourceKit-LSP crash.

See: https://github.com/swiftlang/swift-corelibs-foundation/pull/5657
---
 .../sw/swift-corelibs-foundation/package.nix  |  9 ++
 ...the-environment-and-probe-common-zon.patch | 95 +++++++++++++++++++
 .../tests/nixos-timezones/package.nix         | 31 ++++++
 .../tests/nixos-timezones/src/Package.swift   | 13 +++
 .../nixos-timezones/src/Sources/main.swift    |  1 +
 5 files changed, 149 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/patches/0003-Read-TZDIR-from-the-environment-and-probe-common-zon.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/package.nix
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/src/Package.swift
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/src/Sources/main.swift

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix
index 62d189031707..98f096a9fd6f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   cmake,
   createToolchainStubsHook,
   curl,
@@ -40,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./patches/0001-gnu-install-dirs.patch
     ./patches/0002-Devendor-SwiftFoundation-and-SwiftFoundationICU.patch
+    # Fixes a crash when Foundation can’t find the timezone database on NixOS (because it looks in the wrong place).
+    # See: https://github.com/swiftlang/swift-corelibs-foundation/pull/5657
+    ./patches/0003-Read-TZDIR-from-the-environment-and-probe-common-zon.patch
   ];
 
   strictDeps = true;
@@ -107,6 +111,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.tests = lib.packagesFromDirectoryRecursive {
+    inherit callPackage;
+    directory = ./tests;
+  };
+
   __structuredAttrs = true;
 
   meta = {
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/patches/0003-Read-TZDIR-from-the-environment-and-probe-common-zon.patch b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/patches/0003-Read-TZDIR-from-the-environment-and-probe-common-zon.patch
new file mode 100644
index 000000000000..416e0a1167f6
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/patches/0003-Read-TZDIR-from-the-environment-and-probe-common-zon.patch
@@ -0,0 +1,95 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Natsu Kagami <nki@nkagami.me>
+Date: Mon, 9 Nov 2026 22:04:44 +0100
+Subject: [PATCH 3/3] Read TZDIR from the environment and probe common zoneinfo
+ locations
+
+---
+ Sources/CoreFoundation/CFRuntime.c  |  1 +
+ Sources/CoreFoundation/CFTimeZone.c | 47 ++++++++++++++++++++++++++---
+ 2 files changed, 44 insertions(+), 4 deletions(-)
+
+diff --git a/Sources/CoreFoundation/CFRuntime.c b/Sources/CoreFoundation/CFRuntime.c
+index 33368529..bc16fbbe 100644
+--- a/Sources/CoreFoundation/CFRuntime.c
++++ b/Sources/CoreFoundation/CFRuntime.c
+@@ -1087,6 +1087,7 @@ static struct {
+ #endif
+     {"TZFILE", NULL},
+     {"TZ", NULL},
++    {"TZDIR", NULL},
+     {"NEXT_ROOT", NULL},
+     {"DYLD_IMAGE_SUFFIX", NULL},
+     {"CFProcessPath", NULL},
+diff --git a/Sources/CoreFoundation/CFTimeZone.c b/Sources/CoreFoundation/CFTimeZone.c
+index 29f59b3b..aeb7c73a 100644
+--- a/Sources/CoreFoundation/CFTimeZone.c
++++ b/Sources/CoreFoundation/CFTimeZone.c
+@@ -705,11 +705,44 @@ static void __InitTZStrings(void) {
+ #elif TARGET_OS_ANDROID || TARGET_OS_WINDOWS
+ // Nothing
+ #elif TARGET_OS_LINUX || TARGET_OS_BSD || TARGET_OS_WASI
+-static void __InitTZStrings(void) {
+-    __tzZoneInfo = CFSTR(TZDIR);
+-    __tzDir = TZDIR "zone.tab";
++static Boolean __CFZoneInfoDirectoryExists(const char *dir) {
++    struct stat st;
++    return (0 == stat(dir, &st) && S_ISDIR(st.st_mode));
+ }
+ 
++// Storage for the "zone.tab" path when TZDIR is used. __tzDir has to outlive the __InitTZStrings function.
++static char __tzZoneTabBuffer[CFMaxPathSize];
++
++static void __InitTZStrings(void) {
++    const char *tzdir = __CFgetenv("TZDIR");
++    if (NULL != tzdir && '\0' != tzdir[0]) {
++        char dirBuffer[CFMaxPathSize];
++        // The trailing slash is required
++        int len = snprintf(dirBuffer, sizeof(dirBuffer), "%s%s",
++                           tzdir, ('/' == tzdir[strlen(tzdir) - 1]) ? "" : "/");
++        if (0 < len && (size_t)len < sizeof(dirBuffer) && __CFZoneInfoDirectoryExists(dirBuffer)) {
++            int tabLen = snprintf(__tzZoneTabBuffer, sizeof(__tzZoneTabBuffer), "%szone.tab", dirBuffer);
++            CFStringRef zoneInfo = CFStringCreateWithCString(kCFAllocatorSystemDefault, dirBuffer, kCFStringEncodingASCII);
++            if (NULL != zoneInfo && 0 < tabLen && (size_t)tabLen < sizeof(__tzZoneTabBuffer)) {
++                __tzZoneInfo = zoneInfo;
++                __tzDir = __tzZoneTabBuffer;
++                return;
++            }
++            if (NULL != zoneInfo) CFRelease(zoneInfo);
++        }
++    }
++    if (__CFZoneInfoDirectoryExists(TZDIR)) {
++        __tzZoneInfo = CFSTR(TZDIR);
++        __tzDir = TZDIR "zone.tab";
++    } else if (__CFZoneInfoDirectoryExists("/etc/zoneinfo/")) {
++        __tzZoneInfo = CFSTR("/etc/zoneinfo/");
++        __tzDir = "/etc/zoneinfo/zone.tab";
++    } else {
++        // Not sure what to do here.
++        __tzZoneInfo = CFSTR(TZDIR);
++        __tzDir = TZDIR "zone.tab";
++    }
++}
+ #else
+ #error Unknown or unspecified DEPLOYMENT_TARGET
+ #endif
+@@ -758,9 +791,15 @@ static CFTimeZoneRef __CFTimeZoneCreateSystem(void) {
+     // The link can be relative, we treat this the same as if there was no link
+     if (__tzZoneInfo && (0 < ret) && (linkbuf[0] != '.')) {
+         linkbuf[ret] = '\0';
++        // __tzZoneInfo is not a constant string when TZDIR is used, and
++        // CFStringGetCStringPtr only returns a pointer for constant strings.
++        char tzDirBuffer[CFMaxPathSize];
+         const char *tzZoneInfo = CFStringGetCStringPtr(__tzZoneInfo, kCFStringEncodingASCII);
++        if (NULL == tzZoneInfo) {
++            tzZoneInfo = CFStringGetCString(__tzZoneInfo, tzDirBuffer, sizeof(tzDirBuffer), kCFStringEncodingASCII) ? tzDirBuffer : NULL;
++        }
+         size_t zoneInfoDirLen = CFStringGetLength(__tzZoneInfo);
+-        if (strncmp(linkbuf, tzZoneInfo, zoneInfoDirLen) == 0) {
++        if (NULL != tzZoneInfo && strncmp(linkbuf, tzZoneInfo, zoneInfoDirLen) == 0) {
+             name = CFStringCreateWithBytes(kCFAllocatorSystemDefault, (uint8_t *)linkbuf + zoneInfoDirLen,
+                                            strlen(linkbuf) - zoneInfoDirLen, kCFStringEncodingUTF8, false);
+         } else {
+-- 
+2.56.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/package.nix
new file mode 100644
index 000000000000..c865aeb60028
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/package.nix
@@ -0,0 +1,31 @@
+{
+  swift,
+  stdenv,
+  tzdata,
+}:
+
+# Make sure Foundation reads the timezone database on NixOS. If it can’t find it, the process will crash.
+stdenv.mkDerivation {
+  name = "nixos-timezones";
+
+  src = ./src;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ swift ];
+
+  buildPhase = ''
+    # SourceKit-LSP conveniently (or perhaps not for users) will crash if Foundation can’t find the timezone database.
+    # Notes:
+    # - TZ is set because the builds set TZ to `UTC` by default. When the timezone is UTC, Foundation will not try to
+    #   read `zone.tab`, which is what leads to the crash when it is not found; and
+    # - TZDIR is set because `/etc/zoneinfo` is not accessible in the build sandbox.
+    TZDIR=${tzdata}/share/zoneinfo TZ=EST sourcekit-lsp debug index --project .
+  '';
+
+  installPhase = ''
+    touch "$out"
+  '';
+
+  __structuredAttrs = true;
+}
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/src/Package.swift b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/src/Package.swift
new file mode 100644
index 000000000000..ff2e65d35e7c
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/src/Package.swift
@@ -0,0 +1,13 @@
+// swift-tools-version: 6.0
+
+import PackageDescription
+
+let package = Package(
+    name: "nixos-timezones",
+    products: [
+        .executable(name: "nixos-timezones", targets: ["nixos-timezones"])
+    ],
+    targets: [
+        .executableTarget(name: "nixos-timezones")
+    ]
+)
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/src/Sources/main.swift b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/src/Sources/main.swift
new file mode 100644
index 000000000000..a48ed191bc32
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/tests/nixos-timezones/src/Sources/main.swift
@@ -0,0 +1 @@
+print("Hello, NixOS!")
