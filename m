From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] firefox-esr-140-unwrapped: 140.1.0esr -> 140.2.0esr
Date: Wed, 20 Aug 2025 16:18:00 +0000
Message-ID: <435315.patch.2f045526231f@nixpkgs.nixlore.dev>
In-Reply-To: <435315@nixpkgs.nixlore.dev>
References: <435315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435315/commits/2f045526231fbb2a2adb672e461464cc2174c747
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/140.2.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2025-67/

Fixes: CVE-2025-9179, CVE-2025-9180, CVE-2025-9181, CVE-2025-9183
       CVE-2025-9184, CVE-2025-9185
(cherry picked from commit 9f458892534476a00d21c101f8c7e844c51eff29)
---
 .../browsers/firefox/packages/firefox-esr-140.nix |  4 ++--
 .../build-mozilla-mach/139-relax-apple-sdk.patch  | 13 -------------
 pkgs/build-support/build-mozilla-mach/default.nix | 15 +++++++++------
 3 files changed, 11 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/build-support/build-mozilla-mach/139-relax-apple-sdk.patch

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
index 0364f6122a01..7cedf9d0f095 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-140.nix
@@ -9,11 +9,11 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "140.1.0esr";
+  version = "140.2.0esr";
   applicationName = "Firefox ESR";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "1b5caff9b381cd449c40d148542501f7a31a7151a3f2f888e789c9743af8ee1d1eddbd970f8c0054902d1e1d739221db0cfcf1dc6ab704bb83bbb7b7b6a20055";
+    sha512 = "e4597c4d83ae1a84fce9248fe6ca652af6c3615607fc8973bd917bfdbd2abbceca937fe4c629c0cdc89fa0a5c846b5e2d8a4b44dabf7feb201deb382de0ccc5b";
   };
 
   meta = {
diff --git a/pkgs/build-support/build-mozilla-mach/139-relax-apple-sdk.patch b/pkgs/build-support/build-mozilla-mach/139-relax-apple-sdk.patch
deleted file mode 100644
index 3c7e1271889a..000000000000
--- a/pkgs/build-support/build-mozilla-mach/139-relax-apple-sdk.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/build/moz.configure/toolchain.configure b/build/moz.configure/toolchain.configure
-index 769ac0379045..160734dd386d 100644
---- a/build/moz.configure/toolchain.configure
-+++ b/build/moz.configure/toolchain.configure
-@@ -233,7 +233,7 @@ with only_when(host_is_osx | target_is_osx):
-     )
- 
-     def mac_sdk_min_version():
--        return "15.4"
-+        return "15.2"
- 
-     @depends(
-         "--with-macos-sdk",
diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 43928cdccb2d..75e94c5ccfd8 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -316,12 +316,15 @@ buildStdenv.mkDerivation {
       # https://hg-edge.mozilla.org/mozilla-central/rev/aa8a29bd1fb9
       ./139-wayland-drag-animation.patch
     ]
-    ++ lib.optionals (lib.versionAtLeast version "139" && lib.versionOlder version "141.0.2") [
-      ./139-relax-apple-sdk.patch
-    ]
-    ++ lib.optionals (lib.versionAtLeast version "141.0.2") [
-      ./142-relax-apple-sdk.patch
-    ]
+    ++
+      lib.optionals
+        (
+          lib.versionAtLeast version "141.0.2"
+          || (lib.versionAtLeast version "140.2.0" && lib.versionOlder version "141.0")
+        )
+        [
+          ./142-relax-apple-sdk.patch
+        ]
     ++ lib.optionals (lib.versionOlder version "139") [
       # Fix for missing vector header on macOS
       # https://bugzilla.mozilla.org/show_bug.cgi?id=1959377
