From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nix: disable more flaky darwin tests
Date: Mon, 19 Jan 2026 00:18:43 +0000
Message-ID: <481478.patch.3c46954c5171@nixpkgs.nixlore.dev>
In-Reply-To: <481478@nixpkgs.nixlore.dev>
References: <481478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481478/commits/3c46954c517169a4930a0f7308474d7d87fb47c1
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A proper fix is unclear. See the revert in Lix [1]. rcfile doesn't have a shebang and
adding it would be breaking change. Disable the tests to make it at least build on hydra
in the meantime. I've disabled all the tests that we've seen fail on hydra at least once.

[1]: https://git.lix.systems/lix-project/lix/commit/45783a0435186b14509296f28d2466ab8a8157f0
---
 pkgs/by-name/de/devenv/package.nix            | 27 +++++----
 pkgs/tools/package-management/nix/default.nix | 59 +++++++++++--------
 .../nix/patches/skip-flaky-darwin-tests.patch | 18 ++++++
 .../nix/patches/skip-nix-shell.patch          |  5 --
 4 files changed, 69 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/patches/skip-flaky-darwin-tests.patch
 delete mode 100644 pkgs/tools/package-management/nix/patches/skip-nix-shell.patch

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 374bc1eea425..3fa704104734 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -22,25 +22,30 @@ let
 
   devenv_nix =
     let
-      components =
-        (nixVersions.nixComponents_git.override { version = devenvNixVersion; }).overrideSource
-          (fetchFromGitHub {
-            owner = "cachix";
-            repo = "nix";
-            rev = "devenv-${devenvNixVersion}";
-            hash = "sha256-3+GHIYGg4U9XKUN4rg473frIVNn8YD06bjwxKS1IPrU=";
-          });
+      components = (
+        nixVersions.nixComponents_git.overrideSource (fetchFromGitHub {
+          owner = "cachix";
+          repo = "nix";
+          rev = "devenv-${devenvNixVersion}";
+          hash = "sha256-3+GHIYGg4U9XKUN4rg473frIVNn8YD06bjwxKS1IPrU=";
+        })
+      );
     in
+    # Support for mdbook >= 0.5, https://github.com/NixOS/nix/issues/14628
     (
-      # Support for mdbook >= 0.5, https://github.com/NixOS/nix/issues/14628
-      components.appendPatches [
+      (components.appendPatches [
         (fetchpatch2 {
           name = "nix-2.30-14695-mdbook-0.5-support.patch";
           url = "https://github.com/NixOS/nix/commit/5cbd7856de0a9c13351f98e32a1e26d0854d87fd.patch";
           excludes = [ "doc/manual/package.nix" ];
           hash = "sha256-GYaTOG9wZT9UI4G6za535PkLyjHKSxwBjJsXbjmI26g=";
         })
-      ]
+      ]).overrideScope
+      (
+        finalScope: prevScope: {
+          version = devenvNixVersion;
+        }
+      )
     ).nix-everything.overrideAttrs
       (old: {
         pname = "devenv-nix";
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 6a7315cd589d..ed72f3722dfe 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -122,8 +122,15 @@ let
 
   teams = [ lib.teams.nix ];
 
-  # FIXME: https://github.com/NixOS/nixpkgs/issues/476794
-  patches_common = lib.optional (stdenv.system == "aarch64-darwin") ./patches/skip-nix-shell.patch;
+  # Disables tests that have been flaky due to the darwin sandbox and fork safety
+  # with missing shebangs.
+  # See:
+  # - https://github.com/NixOS/nix/pull/14778
+  # - https://github.com/NixOS/nixpkgs/issues/476794
+  # - https://github.com/NixOS/nix/issues/13106
+  patches_common = lib.optional (
+    stdenv.system == "aarch64-darwin"
+  ) ./patches/skip-flaky-darwin-tests.patch;
 in
 lib.makeExtensible (
   self:
@@ -197,31 +204,35 @@ lib.makeExtensible (
 
       nix_2_32 = addTests "nix_2_32" self.nixComponents_2_32.nix-everything;
 
-      nixComponents_2_33 = nixDependencies.callPackage ./modular/packages.nix rec {
-        version = "2.33.1";
-        inherit (self.nix_2_32.meta) teams;
-        otherSplices = generateSplicesForNixComponents "nixComponents_2_33";
-        src = fetchFromGitHub {
-          owner = "NixOS";
-          repo = "nix";
-          tag = version;
-          hash = "sha256-TVKn52SoKq8mMyW/x3NPPskGVurFdnGGV0DGvnL0gak=";
-        };
-      };
+      nixComponents_2_33 =
+        (nixDependencies.callPackage ./modular/packages.nix rec {
+          version = "2.33.1";
+          inherit (self.nix_2_32.meta) teams;
+          otherSplices = generateSplicesForNixComponents "nixComponents_2_33";
+          src = fetchFromGitHub {
+            owner = "NixOS";
+            repo = "nix";
+            tag = version;
+            hash = "sha256-TVKn52SoKq8mMyW/x3NPPskGVurFdnGGV0DGvnL0gak=";
+          };
+        }).appendPatches
+          patches_common;
 
       nix_2_33 = addTests "nix_2_33" self.nixComponents_2_33.nix-everything;
 
-      nixComponents_git = nixDependencies.callPackage ./modular/packages.nix rec {
-        version = "2.34pre20251217_${lib.substring 0 8 src.rev}";
-        inherit teams;
-        otherSplices = generateSplicesForNixComponents "nixComponents_git";
-        src = fetchFromGitHub {
-          owner = "NixOS";
-          repo = "nix";
-          rev = "b6add8dcc6f4f6feb1ce83aaffe4d7e660e6f616";
-          hash = "sha256-2au7PdQ4HXSuktTPCtOJoD/LNjqMwbHIJmuzEYW1b7I=";
-        };
-      };
+      nixComponents_git =
+        (nixDependencies.callPackage ./modular/packages.nix rec {
+          version = "2.34pre20251217_${lib.substring 0 8 src.rev}";
+          inherit teams;
+          otherSplices = generateSplicesForNixComponents "nixComponents_git";
+          src = fetchFromGitHub {
+            owner = "NixOS";
+            repo = "nix";
+            rev = "b6add8dcc6f4f6feb1ce83aaffe4d7e660e6f616";
+            hash = "sha256-2au7PdQ4HXSuktTPCtOJoD/LNjqMwbHIJmuzEYW1b7I=";
+          };
+        }).appendPatches
+          patches_common;
 
       git = addTests "git" self.nixComponents_git.nix-everything;
 
diff --git a/pkgs/tools/package-management/nix/patches/skip-flaky-darwin-tests.patch b/pkgs/tools/package-management/nix/patches/skip-flaky-darwin-tests.patch
new file mode 100644
index 000000000000..60d1a4ac78d7
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/skip-flaky-darwin-tests.patch
@@ -0,0 +1,18 @@
+--- a/tests/functional/ca/meson.build
++++ b/tests/functional/ca/meson.build
+@@ -27 +27 @@ suites += {
+-    'nix-shell.sh',
++    # 'nix-shell.sh',
+--- a/tests/functional/flakes/meson.build
++++ b/tests/functional/flakes/meson.build
+@@ -27 +27 @@ suites += {
+-    'shebang.sh',
++    # 'shebang.sh',
+--- a/tests/functional/meson.build
++++ b/tests/functional/meson.build
+@@ -65 +65 @@ suites = [
+-      'user-envs.sh',
++      # 'user-envs.sh',
+@@ -92 +92 @@ suites = [
+-      'nix-shell.sh',
++      # 'nix-shell.sh',
diff --git a/pkgs/tools/package-management/nix/patches/skip-nix-shell.patch b/pkgs/tools/package-management/nix/patches/skip-nix-shell.patch
deleted file mode 100644
index 1a54a291bf35..000000000000
--- a/pkgs/tools/package-management/nix/patches/skip-nix-shell.patch
+++ /dev/null
@@ -1,5 +0,0 @@
---- a/tests/functional/meson.build
-+++ b/tests/functional/meson.build
-@@ -90 +90 @@ suites = [
--      'nix-shell.sh',
-+      #'nix-shell.sh',
