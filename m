From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] firefox-beta-unwrapped: migrate to by-name
Date: Sat, 04 Jul 2026 23:44:50 +0000
Message-ID: <538533.patch.96846cd54240@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/96846cd54240254d20af83d52f8dbc4c0a22140b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../firefox/packages/firefox-beta.nix         | 40 -----------------
 .../fi/firefox-beta-unwrapped/package.nix     | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 12 -----
 3 files changed, 44 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix
 create mode 100644 pkgs/by-name/fi/firefox-beta-unwrapped/package.nix

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix
deleted file mode 100644
index 2212b456dfb0..000000000000
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix
+++ /dev/null
@@ -1,40 +0,0 @@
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
-  pname = "firefox-beta";
-  binaryName = "firefox-beta";
-  version = "152.0b10";
-  applicationName = "Firefox Beta";
-  src = fetchurl {
-    url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "531117225f690736e529d654766136878e3c719ec500860fcd578d9bf93f2e46f2887f0c4ba21dd17884cc41bda37fbd735c998091a0e1b0eb72d5d43f4f2339";
-  };
-
-  meta = {
-    changelog = "https://www.mozilla.org/en-US/firefox/${lib.versions.majorMinor version}beta/releasenotes/";
-    description = "Web browser built from Firefox Beta Release source tree";
-    homepage = "http://www.mozilla.com/en-US/firefox/";
-    maintainers = with lib.maintainers; [ jopejoe1 ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.buildPlatform.is32bit;
-    # since Firefox 60, build on 32-bit platforms fails with "out of memory".
-    # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
-    maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
-    license = lib.licenses.mpl20;
-    mainProgram = binaryName;
-  };
-  tests = {
-    inherit (nixosTests) firefox-beta;
-  };
-  updateScript = callPackage ../update.nix {
-    attrPath = "firefox-beta-unwrapped";
-    versionSuffix = "b[0-9]*";
-  };
-}
diff --git a/pkgs/by-name/fi/firefox-beta-unwrapped/package.nix b/pkgs/by-name/fi/firefox-beta-unwrapped/package.nix
new file mode 100644
index 000000000000..8314aed84ed7
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-beta-unwrapped/package.nix
@@ -0,0 +1,44 @@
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
+  pname = "firefox-beta";
+  binaryName = "firefox-beta";
+  version = "152.0b10";
+  applicationName = "Firefox Beta";
+
+  src = fetchurl {
+    url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
+    sha512 = "531117225f690736e529d654766136878e3c719ec500860fcd578d9bf93f2e46f2887f0c4ba21dd17884cc41bda37fbd735c998091a0e1b0eb72d5d43f4f2339";
+  };
+
+  meta = {
+    changelog = "https://www.mozilla.org/en-US/firefox/${lib.versions.majorMinor version}beta/releasenotes/";
+    description = "Web browser built from Firefox Beta Release source tree";
+    homepage = "http://www.mozilla.com/en-US/firefox/";
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.buildPlatform.is32bit;
+    # since Firefox 60, build on 32-bit platforms fails with "out of memory".
+    # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
+    maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
+    license = lib.licenses.mpl20;
+    mainProgram = binaryName;
+  };
+
+  tests = {
+    inherit (nixosTests) firefox-beta;
+  };
+
+  updateScript = callPackage firefox-unwrapped.updateScriptModule {
+    attrPath = "firefox-beta-unwrapped";
+    versionSuffix = "b[0-9]*";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07a3a5087eec..f4eb0685fe97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8682,18 +8682,6 @@ with pkgs;
       buildMozillaMach
       ;
   };
-  firefox-beta-unwrapped =
-    import ../applications/networking/browsers/firefox/packages/firefox-beta.nix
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
   firefox-devedition-unwrapped =
     import ../applications/networking/browsers/firefox/packages/firefox-devedition.nix
       {
