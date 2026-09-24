From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsecretspec: rename secretspec-ffi and update to 0.21.0
Date: Thu, 24 Sep 2026 04:43:58 +0000
Message-ID: <566390.patch.665bc767c343@nixpkgs.nixlore.dev>
In-Reply-To: <566390@nixpkgs.nixlore.dev>
References: <566390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566390/commits/665bc767c3433e91ade7e551c770f14fa579ce42
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow the upstream native library rename, update cargo-c targets and pkg-config tests, and retain secretspec-ffi as a package alias. Document the native consumer migration in the 26.11 release notes.

https://github.com/cachix/secretspec/releases/tag/v0.21.0

Assisted-by: OpenAI Codex CLI 0.155.1 (gpt-6-sol)
---
 doc/release-notes/rl-2611.section.md       |  5 ++
 pkgs/by-name/li/libsecretspec/package.nix  | 91 ++++++++++++++++++++++
 pkgs/by-name/se/secretspec-ffi/package.nix | 91 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 4 files changed, 97 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/li/libsecretspec/package.nix
 delete mode 100644 pkgs/by-name/se/secretspec-ffi/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 0de5d13ed18a..131707ac1697 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -184,6 +184,11 @@
 
 - `librest` providing 0.7 ABI was removed. `librest_1_0` providing 1.0 ABI was renamed to `librest` and `librest_1_0` was kept as an alias.
 
+- `secretspec-ffi` has been renamed to `libsecretspec` and updated to 0.21.0.
+  The old package attribute remains an alias, but native consumers must rebuild
+  against the new `libsecretspec` library and pkg-config module. The separate
+  `libsecretspec-resolver` package provides a C client for `secretspec serve`.
+
 - `luaPackages.lrexlib-pcre` has been removed as part of the process to fully migrate from the end-of-life PRCE library to PCRE2. `luaPackages.lrexlib-pcre2` and multiple other versions of lrexlib can be used instead.
 
 - `hostapd` was upgraded to version 2.12+, which moves move supported, basic, and beacon transmission rate configuration to be at BSS level instead of per-radio for all BSSs. Refer to the [upstream example config](https://git.w1.fi/cgit/hostap/plain/hostapd/hostapd.conf) for details.
diff --git a/pkgs/by-name/li/libsecretspec/package.nix b/pkgs/by-name/li/libsecretspec/package.nix
new file mode 100644
index 000000000000..bd9c639e718d
--- /dev/null
+++ b/pkgs/by-name/li/libsecretspec/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  rustPlatform,
+  fetchFromGitHub,
+  cargo-c,
+  nix-update-script,
+  pkg-config,
+  runCommandCC,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "libsecretspec";
+  version = "0.21.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cachix";
+    repo = "secretspec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-12jIhLZhtyQwkt2vKHqjGOuKSwwevcxzp8Ii02RTMLY=";
+  };
+
+  cargoHash = "sha256-yqBAhnHBwKbSyH8sEDo6y0xGUdKJgHd3Gsr1sTS/bRc=";
+
+  nativeBuildInputs = [ cargo-c ];
+
+  # Keep the static archive intact while removing non-exported symbols from the shared library.
+  stripDebugFlags = if stdenv.hostPlatform.isDarwin then [ "-x" ] else [ "--strip-unneeded" ];
+  stripExclude = [ "lib/libsecretspec.a" ];
+
+  buildPhase = ''
+    runHook preBuild
+    ${buildPackages.rust.envVars.setEnv} cargo cbuild -p libsecretspec -j $NIX_BUILD_CORES \
+      --profile dist --frozen --prefix=${placeholder "out"} \
+      --target ${stdenv.hostPlatform.rust.rustcTarget}
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ${buildPackages.rust.envVars.setEnv} cargo cinstall -p libsecretspec -j $NIX_BUILD_CORES \
+      --profile dist --frozen --prefix=${placeholder "out"} \
+      --target ${stdenv.hostPlatform.rust.rustcTarget}
+    runHook postInstall
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    ${buildPackages.rust.envVars.setEnv} cargo ctest -p libsecretspec -j $NIX_BUILD_CORES \
+      --profile dist --frozen --prefix=${placeholder "out"} \
+      --target ${stdenv.hostPlatform.rust.rustcTarget}
+    runHook postCheck
+  '';
+
+  passthru = {
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
+      smoke =
+        runCommandCC "${finalAttrs.pname}-smoke-test"
+          {
+            nativeBuildInputs = [ pkg-config ];
+            buildInputs = [ finalAttrs.finalPackage ];
+          }
+          ''
+            $CC ${finalAttrs.src}/libsecretspec/tests/smoke.c \
+              $(pkg-config --cflags --libs libsecretspec) \
+              -o smoke
+            ./smoke
+            touch $out
+          '';
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "C ABI for resolving secrets through SecretSpec";
+    homepage = "https://secretspec.dev";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      domenkozar
+      sandydoo
+    ];
+    pkgConfigModules = [ "libsecretspec" ];
+  };
+})
diff --git a/pkgs/by-name/se/secretspec-ffi/package.nix b/pkgs/by-name/se/secretspec-ffi/package.nix
deleted file mode 100644
index 6ba1be090952..000000000000
--- a/pkgs/by-name/se/secretspec-ffi/package.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPackages,
-  rustPlatform,
-  fetchFromGitHub,
-  cargo-c,
-  nix-update-script,
-  pkg-config,
-  runCommandCC,
-  testers,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "secretspec-ffi";
-  version = "0.19.0";
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "cachix";
-    repo = "secretspec";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-u6zfPsyLoktLQTE8OEDhK0GtiogOw/3ML4zpDVhSrX0=";
-  };
-
-  cargoHash = "sha256-ogeNTp94FJv7p+eZgrLUK1i63VCHiqHd7BsP+jDMHVc=";
-
-  nativeBuildInputs = [ cargo-c ];
-
-  # Keep the static archive intact while removing non-exported symbols from the shared library.
-  stripDebugFlags = if stdenv.hostPlatform.isDarwin then [ "-x" ] else [ "--strip-unneeded" ];
-  stripExclude = [ "lib/libsecretspec_ffi.a" ];
-
-  buildPhase = ''
-    runHook preBuild
-    ${buildPackages.rust.envVars.setEnv} cargo cbuild -p secretspec-ffi -j $NIX_BUILD_CORES \
-      --profile dist --frozen --prefix=${placeholder "out"} \
-      --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    ${buildPackages.rust.envVars.setEnv} cargo cinstall -p secretspec-ffi -j $NIX_BUILD_CORES \
-      --profile dist --frozen --prefix=${placeholder "out"} \
-      --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postInstall
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-    ${buildPackages.rust.envVars.setEnv} cargo ctest -p secretspec-ffi -j $NIX_BUILD_CORES \
-      --profile dist --frozen --prefix=${placeholder "out"} \
-      --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postCheck
-  '';
-
-  passthru = {
-    tests = {
-      pkg-config = testers.hasPkgConfigModules {
-        package = finalAttrs.finalPackage;
-        versionCheck = true;
-      };
-      smoke =
-        runCommandCC "${finalAttrs.pname}-smoke-test"
-          {
-            nativeBuildInputs = [ pkg-config ];
-            buildInputs = [ finalAttrs.finalPackage ];
-          }
-          ''
-            $CC ${finalAttrs.src}/secretspec-ffi/tests/smoke.c \
-              $(pkg-config --cflags --libs secretspec_ffi) \
-              -o smoke
-            ./smoke
-            touch $out
-          '';
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "C ABI for resolving secrets through SecretSpec";
-    homepage = "https://secretspec.dev";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      domenkozar
-      sandydoo
-    ];
-    pkgConfigModules = [ "secretspec_ffi" ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index eef772124785..2ac5cb90347a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2309,6 +2309,7 @@ mapAliases {
   sdnotify-wrapper = skawarePackages.sdnotify-wrapper;
   seafile-server = throw "'seafile-server' has been removed as it is unmaintained"; # Added 2025-08-21
   seahub = throw "'seahub' has been removed as it is unmaintained"; # Added 2025-08-21
+  secretspec-ffi = libsecretspec; # Added 2026-09-23
   securefs = throw "'securefs' has been removed as it depends on fuse2"; # Added 2026-05-05
   semantik = throw "'semantik' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   semiphemeral = throw "'semiphemeral' has been removed as it is archived upstream"; # Added 2025-11-06
