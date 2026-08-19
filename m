From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] taskwarrior3: 3.4.2 -> 3.5.0
Date: Wed, 19 Aug 2026 10:13:20 +0000
Message-ID: <554240.patch.496ce0af7477@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/496ce0af74777d1b958d5a9458138ed570adcdea
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GothenburgBitFactory/taskwarrior/compare/v3.4.2...v3.5.0

Changelog: https://github.com/GothenburgBitFactory/taskwarrior/releases/tag/v3.5.0
---
 pkgs/by-name/ta/taskwarrior3/package.nix | 40 +++++++++++++-----------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 78473a434bfb..1e738ab904a9 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 
   # nativeBuildInputs
   cmake,
@@ -25,18 +26,26 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "taskwarrior";
-  version = "3.4.2";
+  version = "3.5.0";
   src = fetchFromGitHub {
     owner = "GothenburgBitFactory";
     repo = "taskwarrior";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y0jnAW4OtPI9GCOSFRPf8/wo4qBB6O1FASj40S601+E=";
+    hash = "sha256-ckVYO7Z5nF2xvPU4K/dktx/ht4gKTASlzZNkDjXXKyg=";
     fetchSubmodules = true;
   };
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-03HG8AGe6PJ516zL23iNjGUYmGOZa8NuFljb1ll2pjs=";
+    hash = "sha256-vNi/gVzIzTXuuPkWNimDwPJG7COWJATzGaT6J4UrrTk=";
   };
+  patches = [
+    # Installs properly Bash scripts, just like fish. See:
+    # https://github.com/GothenburgBitFactory/taskwarrior/pull/4173
+    (fetchpatch {
+      url = "https://github.com/GothenburgBitFactory/taskwarrior/commit/c1958786deb9be8b245b4fc4c3efd0258cd70782.patch";
+      hash = "sha256-i/9m/ipF+yc2iMNoNWH4i2myUOilyKNqP2A5zWkCJaQ=";
+    })
+  ];
 
   # The CMakeLists files used by upstream issue a `cargo install` command to
   # install a rust tool (cxxbridge-cmd) that is supposed to be included in the Cargo.toml's and
@@ -81,32 +90,27 @@ stdenv.mkDerivation (finalAttrs: {
     libuuid
   ];
 
-  doCheck = true;
+  # The test suite is run as an installCheck instead of a check: since
+  # https://github.com/GothenburgBitFactory/taskwarrior/commit/76537e107da1654e81df9713df25dbb8fadf4320
+  # (3.5.0) the default config includes `default.theme`, which `task` looks
+  # up at its compiled-in $out/share/doc/task/rc (TASK_RCDIR). That path is
+  # only populated once `installPhase` has run, so the tests need to run
+  # after install, not before.
+  doInstallCheck = true;
   # See:
   # https://github.com/GothenburgBitFactory/taskwarrior/blob/v3.4.1/doc/devel/contrib/development.md#run-the-test-suite
-  preCheck = ''
+  preInstallCheck = ''
     make test_runner
   '';
-  nativeCheckInputs = [
-    python3
-  ];
-
-  doInstallCheck = true;
-
+  installCheckTarget = "test";
   nativeInstallCheckInputs = [
+    python3
     versionCheckHook
   ];
 
   versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
 
   postInstall = ''
-    # ZSH is installed automatically from some reason, only bash and fish need
-    # manual installation
-    installShellCompletion --cmd task \
-      --bash $out/share/doc/task/scripts/bash/task.sh \
-      --fish $out/share/doc/task/scripts/fish/task.fish
-    rm -r $out/share/doc/task/scripts/bash
-    rm -r $out/share/doc/task/scripts/fish
     # Install vim and neovim plugin
     mkdir -p $out/share/vim-plugins
     mv $out/share/doc/task/scripts/vim $out/share/vim-plugins/task
