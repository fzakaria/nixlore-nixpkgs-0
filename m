From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromium: fix building M143 by using newer Rust
Date: Tue, 02 Dec 2025 22:58:40 +0000
Message-ID: <467299.patch.a9acdeb945ee@nixpkgs.nixlore.dev>
In-Reply-To: <467299@nixpkgs.nixlore.dev>
References: <467299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467299/commits/a9acdeb945eec2ea9ab7ee3a8c6b8d77fb00e315
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix   |  2 +-
 .../networking/browsers/chromium/default.nix  | 86 +++++++++++--------
 2 files changed, 51 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index c9408c2f241e..964a11f50a0f 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -556,7 +556,7 @@ let
       # exact version or even running a newer version.
       ./patches/chromium-136-nodejs-assert-minimal-version-instead-of-exact-match.patch
     ]
-    ++ lib.optionals (chromiumVersionAtLeast "140") [
+    ++ lib.optionals (chromiumVersionAtLeast "140" && lib.versionOlder rustcVersion "1.89.0") [
       # Fix building with too old Rust (< 1.89)
       # ld.lld: error: undefined symbol: __rust_no_alloc_shim_is_unstable
       (fetchpatch {
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index eaf41cdf95d2..e6bd049bf672 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -39,7 +39,11 @@
 }:
 
 let
-  stdenv = pkgs.rustc.llvmPackages.stdenv;
+  stdenv =
+    if lib.versionAtLeast upstream-info.version "143" then
+      pkgs.rustPackages_1_89.rustc.llvmPackages.stdenv
+    else
+      pkgs.rustc.llvmPackages.stdenv;
 
   # Helper functions for changes that depend on specific versions:
   warnObsoleteVersionConditional =
@@ -71,42 +75,52 @@ let
   chromium = rec {
     inherit stdenv upstream-info;
 
-    mkChromiumDerivation = callPackage ./common.nix {
-      inherit chromiumVersionAtLeast versionRange;
-      inherit
-        proprietaryCodecs
-        cupsSupport
-        pulseSupport
-        ungoogled
-        ;
-      gnChromium = buildPackages.gn.overrideAttrs (oldAttrs: {
-        version = if (upstream-info.deps.gn ? "version") then upstream-info.deps.gn.version else "0";
-        src = fetchgit {
-          url = "https://gn.googlesource.com/gn";
-          inherit (upstream-info.deps.gn) rev hash;
-          # compat shim release-25.05 to match the new src FOD from unstable
-          leaveDotGit = true;
-          deepClone = true;
-          postFetch = ''
-            cd "$out"
-            mkdir .nix-files
-            git rev-parse --short=12 HEAD > .nix-files/REV_SHORT
-            git describe --match initial-commit | cut -d- -f3 > .nix-files/REV_NUM
-            find "$out" -name .git -print0 | xargs -0 rm -rf
-          '';
+    mkChromiumDerivation = callPackage ./common.nix (
+      {
+        inherit chromiumVersionAtLeast versionRange;
+        inherit
+          proprietaryCodecs
+          cupsSupport
+          pulseSupport
+          ungoogled
+          ;
+        gnChromium = buildPackages.gn.overrideAttrs (oldAttrs: {
+          version = if (upstream-info.deps.gn ? "version") then upstream-info.deps.gn.version else "0";
+          src = fetchgit {
+            url = "https://gn.googlesource.com/gn";
+            inherit (upstream-info.deps.gn) rev hash;
+            # compat shim release-25.05 to match the new src FOD from unstable
+            leaveDotGit = true;
+            deepClone = true;
+            postFetch = ''
+              cd "$out"
+              mkdir .nix-files
+              git rev-parse --short=12 HEAD > .nix-files/REV_SHORT
+              git describe --match initial-commit | cut -d- -f3 > .nix-files/REV_NUM
+              find "$out" -name .git -print0 | xargs -0 rm -rf
+            '';
+          };
+
+          # Relax hardening as otherwise gn unstable 2024-06-06 and later fail with:
+          # cc1plus: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
+          hardeningDisable = [ "format" ];
+
+          # At the time of writing, gn is at v2024-05-13 and has a backported patch.
+          # This patch appears to be already present in v2024-09-09 (from M130), which
+          # results in the patch not applying and thus failing the build.
+          # As a work around until gn is updated again, we filter specifically that patch out.
+          patches = lib.filter (e: lib.getName e != "LFS64.patch") oldAttrs.patches;
+        });
+      }
+      // lib.optionalAttrs (lib.versionAtLeast upstream-info.version "143") {
+        buildPackages = buildPackages // {
+          rustc = buildPackages.rustPackages_1_89.rustc;
         };
-
-        # Relax hardening as otherwise gn unstable 2024-06-06 and later fail with:
-        # cc1plus: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
-        hardeningDisable = [ "format" ];
-
-        # At the time of writing, gn is at v2024-05-13 and has a backported patch.
-        # This patch appears to be already present in v2024-09-09 (from M130), which
-        # results in the patch not applying and thus failing the build.
-        # As a work around until gn is updated again, we filter specifically that patch out.
-        patches = lib.filter (e: lib.getName e != "LFS64.patch") oldAttrs.patches;
-      });
-    };
+        pkgsBuildBuild = pkgsBuildBuild // {
+          rustc = pkgsBuildBuild.rustPackages_1_89.rustc;
+        };
+      }
+    );
 
     browser = callPackage ./browser.nix {
       inherit chromiumVersionAtLeast enableWideVine ungoogled;
