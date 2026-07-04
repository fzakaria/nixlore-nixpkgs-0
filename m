From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] firefox-devedition-unwrapped: migrate to by-name
Date: Sat, 04 Jul 2026 23:44:52 +0000
Message-ID: <538533.patch.0a810b52713b@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/0a810b52713b106970fc8fab0e6ad22db8df1414
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../firefox/packages/firefox-devedition.nix   | 55 ------------------
 .../firefox-devedition-unwrapped/package.nix  | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 12 ----
 3 files changed, 57 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
 create mode 100644 pkgs/by-name/fi/firefox-devedition-unwrapped/package.nix

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
deleted file mode 100644
index 8b7ee5d85834..000000000000
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  stdenv,
-  lib,
-  callPackage,
-  fetchurl,
-  nixosTests,
-  buildMozillaMach,
-}:
-
-buildMozillaMach rec {
-  pname = "firefox-devedition";
-  binaryName = "firefox-devedition";
-  version = "152.0b8";
-  applicationName = "Firefox Developer Edition";
-  requireSigning = false;
-  branding = "browser/branding/aurora";
-  src = fetchurl {
-    url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "e76142f19c3eccfeedd069bb14a6732b73a848ecbd16e74b6902e73b560db023611fabfef238d2f92b522ad75bb24d9368e2a75dfac9a6ff6c665a542445f157";
-  };
-
-  # buildMozillaMach sets MOZ_APP_REMOTINGNAME during configuration, but
-  # unfortunately if the branding file also defines MOZ_APP_REMOTINGNAME, the
-  # branding file takes precedence. ("aurora" is the only branding to do this,
-  # so far.) We remove it so that the name set in buildMozillaMach takes
-  # effect.
-  extraPostPatch = ''
-    sed -i '/^MOZ_APP_REMOTINGNAME=/d' browser/branding/aurora/configure.sh
-  '';
-
-  meta = {
-    changelog = "https://www.mozilla.org/en-US/firefox/${lib.versions.majorMinor version}beta/releasenotes/";
-    description = "Web browser built from Firefox Developer Edition source tree";
-    homepage = "http://www.mozilla.com/en-US/firefox/";
-    maintainers = with lib.maintainers; [
-      jopejoe1
-      rhendric
-    ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.buildPlatform.is32bit;
-    # since Firefox 60, build on 32-bit platforms fails with "out of memory".
-    # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
-    maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
-    license = lib.licenses.mpl20;
-    mainProgram = binaryName;
-  };
-  tests = {
-    inherit (nixosTests) firefox-devedition;
-  };
-  updateScript = callPackage ../update.nix {
-    attrPath = "firefox-devedition-unwrapped";
-    versionSuffix = "b[0-9]*";
-    baseUrl = "https://archive.mozilla.org/pub/devedition/releases/";
-  };
-}
diff --git a/pkgs/by-name/fi/firefox-devedition-unwrapped/package.nix b/pkgs/by-name/fi/firefox-devedition-unwrapped/package.nix
new file mode 100644
index 000000000000..504a767de8a4
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-devedition-unwrapped/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  callPackage,
+  fetchurl,
+  nixosTests,
+  buildMozillaMach,
+  firefox-unwrapped,
+}:
+
+buildMozillaMach rec {
+  pname = "firefox-devedition";
+  binaryName = "firefox-devedition";
+  version = "152.0b8";
+  applicationName = "Firefox Developer Edition";
+  requireSigning = false;
+  branding = "browser/branding/aurora";
+  src = fetchurl {
+    url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
+    sha512 = "e76142f19c3eccfeedd069bb14a6732b73a848ecbd16e74b6902e73b560db023611fabfef238d2f92b522ad75bb24d9368e2a75dfac9a6ff6c665a542445f157";
+  };
+
+  # buildMozillaMach sets MOZ_APP_REMOTINGNAME during configuration, but
+  # unfortunately if the branding file also defines MOZ_APP_REMOTINGNAME, the
+  # branding file takes precedence. ("aurora" is the only branding to do this,
+  # so far.) We remove it so that the name set in buildMozillaMach takes
+  # effect.
+  extraPostPatch = ''
+    sed -i '/^MOZ_APP_REMOTINGNAME=/d' browser/branding/aurora/configure.sh
+  '';
+
+  meta = {
+    changelog = "https://www.mozilla.org/en-US/firefox/${lib.versions.majorMinor version}beta/releasenotes/";
+    description = "Web browser built from Firefox Developer Edition source tree";
+    homepage = "http://www.mozilla.com/en-US/firefox/";
+    maintainers = with lib.maintainers; [
+      jopejoe1
+      rhendric
+    ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.buildPlatform.is32bit;
+    # since Firefox 60, build on 32-bit platforms fails with "out of memory".
+    # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
+    maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
+    license = lib.licenses.mpl20;
+    mainProgram = binaryName;
+  };
+  tests = {
+    inherit (nixosTests) firefox-devedition;
+  };
+
+  updateScript = callPackage firefox-unwrapped.updateScriptModule {
+    attrPath = "firefox-devedition-unwrapped";
+    versionSuffix = "b[0-9]*";
+    baseUrl = "https://archive.mozilla.org/pub/devedition/releases/";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc5a29ae9218..c942a6c2bac5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8672,18 +8672,6 @@ with pkgs;
   buildMozillaMach =
     opts: callPackage (import ../build-support/build-mozilla-mach/default.nix opts) { };
 
-  firefox-devedition-unwrapped =
-    import ../applications/networking/browsers/firefox/packages/firefox-devedition.nix
-      {
-        inherit
-          stdenv
-          lib
-          callPackage
-          fetchurl
-          nixosTests
-          buildMozillaMach
-          ;
-      };
   firefox-esr-140-unwrapped =
     import ../applications/networking/browsers/firefox/packages/firefox-esr-140.nix
       {
