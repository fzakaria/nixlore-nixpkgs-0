From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release.nix: clean up channel blockers and add reasons
Date: Sun, 15 Nov 2026 12:19:49 +0000
Message-ID: <588573.patch.2733a44bbd5b@nixpkgs.nixlore.dev>
In-Reply-To: <588573@nixpkgs.nixlore.dev>
References: <588573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588573/commits/2733a44bbd5bc983da21111a37d9c8689778c0fa
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 55 +++++++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 25 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index b6fb991a77ab..a5fb30b2f817 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -114,51 +114,56 @@ let
       meta.description = "Release-critical builds for the Nixpkgs unstable channel";
       constituents = concatLists [
         [
+          # Published nixpkgs
           jobs.tarball
+          # Sanity
           jobs.release-checks
+          # Hydra Debuging
           jobs.metrics
+          # Docs
           jobs.manual
         ]
+        # Bootstrapping
         (collect isDerivation jobs.stdenvBootstrapTools)
+
+        # Lib
         (onSupported jobs.tests.lib-tests)
         (onSupported jobs.tests.pkgs-lib.formats-tests)
+
+        # Core
         (onSupported jobs.stdenv)
+        (onSupported jobs.nix)
+        (onSupported jobs.git)
+
+        # Depends on packages that need to be built on Linux
+        (onSupportedDarwin jobs.darwin.linux-builder)
+
+        # Basic Language support
         (onSupported jobs.cargo)
         (onSupported jobs.go)
+        (onSupported jobs.python3)
+
+        # Linux Kernel
         (onSupportedLinux jobs.linux)
-        (onSupported jobs.nix)
+
+        # Docs
         (onSupported jobs.pandoc)
-        (onSupported jobs.python3)
-        # Needed by contributors to test PRs (by inclusion of the PR template)
-        (onSupported jobs.nixpkgs-review)
+
         # Needed for support
         (onSupported jobs.nix-info)
         (onSupported jobs.nix-info-tested)
-        # Ensure that X11/GTK are in order.
-        (onSupportedLinux jobs.firefox-unwrapped)
-        (onSupported jobs.cachix)
-        (onSupported jobs.devenv)
-        (onSupported jobs.git)
-        (onSupported jobs.mariadb)
-        (onSupported jobs.vim)
-        (onSupported jobs.inkscape)
-        (onSupported jobs.qt5.qtmultimedia)
-        (onSupportedDarwin jobs.darwin.linux-builder)
 
-        /*
-          TODO: re-add tests; context: https://github.com/NixOS/nixpkgs/commit/36587a587ab191eddd868179d63c82cdd5dee21b
+        # Default Browser
+        (onSupportedLinux jobs.firefox-unwrapped)
 
-          jobs.tests.cc-wrapper.default.x86_64-linux
+        # Default Editor
+        (onSupported jobs.nano)
 
-          # broken see issue #40038
+        # Sanity check for GTK
+        (onSupported jobs.inkscape)
 
-          jobs.tests.cc-wrapper.llvmPackages.clang.x86_64-linux
-          jobs.tests.cc-wrapper.llvmPackages.libcxx.x86_64-linux
-          jobs.tests.cc-multilib-gcc.x86_64-linux
-          jobs.tests.cc-multilib-clang.x86_64-linux
-          jobs.tests.stdenv-inputs.x86_64-linux
-          jobs.tests.stdenv.hooks.patch-shebangs.x86_64-linux
-        */
+        # Sanity check for QT
+        (onSupported jobs.audacity)
       ];
     };
 
