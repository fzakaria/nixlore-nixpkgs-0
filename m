From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix: disable more flaky darwin tests
Date: Thu, 22 Jan 2026 13:46:28 +0000
Message-ID: <482684.patch.702fc5d6e71a@nixpkgs.nixlore.dev>
In-Reply-To: <482684@nixpkgs.nixlore.dev>
References: <482684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482684/commits/702fc5d6e71ada8f5c1566f35e819790ccdd15ba
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A proper fix is unclear. See the revert in Lix [1]. rcfile doesn't have a shebang and
adding it would be breaking change. Disable the tests to make it at least build on hydra
in the meantime. I've disabled all the tests that we've seen fail on hydra at least once.

[1]: https://git.lix.systems/lix-project/lix/commit/45783a0435186b14509296f28d2466ab8a8157f0

(cherry picked from commit 3c46954c517169a4930a0f7308474d7d87fb47c1)
---
 pkgs/tools/package-management/nix/default.nix | 35 ++++++++++++-------
 .../nix/patches/skip-flaky-darwin-tests.patch | 18 ++++++++++
 .../nix/patches/skip-nix-shell.patch          |  5 ---
 3 files changed, 40 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/patches/skip-flaky-darwin-tests.patch
 delete mode 100644 pkgs/tools/package-management/nix/patches/skip-nix-shell.patch

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index faaf7b2c01e2..f202eb51202f 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -126,8 +126,15 @@ let
   ];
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
@@ -202,17 +209,19 @@ lib.makeExtensible (
 
       nix_2_32 = addTests "nix_2_32" self.nixComponents_2_32.nix-everything;
 
-      nixComponents_git = nixDependencies.callPackage ./modular/packages.nix rec {
-        version = "2.33pre20251107_${lib.substring 0 8 src.rev}";
-        inherit maintainers teams;
-        otherSplices = generateSplicesForNixComponents "nixComponents_git";
-        src = fetchFromGitHub {
-          owner = "NixOS";
-          repo = "nix";
-          rev = "479b6b73a9576452c14ca66b7f3cd4873969077e";
-          hash = "sha256-eBjgsauQXFz2yeiNoPEzgkf7uyV+S8HYCQgZhPVx/9I=";
-        };
-      };
+      nixComponents_git =
+        (nixDependencies.callPackage ./modular/packages.nix rec {
+          version = "2.33pre20251107_${lib.substring 0 8 src.rev}";
+          inherit maintainers teams;
+          otherSplices = generateSplicesForNixComponents "nixComponents_git";
+          src = fetchFromGitHub {
+            owner = "NixOS";
+            repo = "nix";
+            rev = "479b6b73a9576452c14ca66b7f3cd4873969077e";
+            hash = "sha256-eBjgsauQXFz2yeiNoPEzgkf7uyV+S8HYCQgZhPVx/9I=";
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
