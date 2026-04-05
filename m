From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gradient: init at 2.0.0
Date: Sun, 05 Apr 2026 15:31:22 +0000
Message-ID: <506976.patch.ba52e85bdd8f@nixpkgs.nixlore.dev>
In-Reply-To: <506976@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976/commits/ba52e85bdd8f0e73523bf0037f468442935f89e7
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradient/frontend.nix | 72 +++++++++++++++++++++
 pkgs/by-name/gr/gradient/nix.nix      | 37 +++++++++++
 pkgs/by-name/gr/gradient/package.nix  | 93 +++++++++++++++++++++++++++
 3 files changed, 202 insertions(+)
 create mode 100644 pkgs/by-name/gr/gradient/frontend.nix
 create mode 100644 pkgs/by-name/gr/gradient/nix.nix
 create mode 100644 pkgs/by-name/gr/gradient/package.nix

diff --git a/pkgs/by-name/gr/gradient/frontend.nix b/pkgs/by-name/gr/gradient/frontend.nix
new file mode 100644
index 000000000000..55a2e9d5a53e
--- /dev/null
+++ b/pkgs/by-name/gr/gradient/frontend.nix
@@ -0,0 +1,72 @@
+{
+  dart-sass,
+  fetchPnpmDeps,
+  gradient,
+  lib,
+  nodejs,
+  pnpm,
+  pnpmConfigHook,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gradient-frontend";
+  inherit (gradient) version src;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  sourceRoot = "${finalAttrs.src.name}/frontend";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit pnpm;
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+
+    fetcherVersion = 4;
+    hash = "sha256-MWtrbUDTWhPfJ8Uu7SjG4shg3mLPTIOfmywYiygPsFU=";
+  };
+
+  nativeBuildInputs = [
+    dart-sass
+    nodejs
+    pnpm
+    pnpmConfigHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    echo "exports.compilerCommand = ['dart-sass'];" > \
+      node_modules/.pnpm/sass-embedded@*/node_modules/sass-embedded/dist/lib/src/compiler-path.js
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/gradient-frontend
+    cp -rL dist/gradient-frontend/browser/* $out/share/gradient-frontend/
+    install -Dm444 dist/gradient-frontend/3rdpartylicenses.txt \
+      $out/share/doc/gradient-frontend/3rdpartylicenses.txt
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Nix-CI for Teams (web frontend)";
+    inherit (gradient.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/gr/gradient/nix.nix b/pkgs/by-name/gr/gradient/nix.nix
new file mode 100644
index 000000000000..79c6f57aad57
--- /dev/null
+++ b/pkgs/by-name/gr/gradient/nix.nix
@@ -0,0 +1,37 @@
+{
+  nixVersions,
+  src,
+}:
+let
+  patches = map (name: "${src}/nix/patches/nix/${name}") [
+    "0001-libexpr-c-expose-nix_get_derivation-and-nix_value_au.patch"
+    "0002-libexpr-c-Add-C-API-function-nix_eval_state_builder_.patch"
+    "0003-libflake-c-expose-nix_locked_flake_get_fingerprint.patch"
+    "0004-libstore-c-expose-nix_store_add_temp_root-and-nix_st.patch"
+    "0005-libexpr-c-expose-nix_eval_state_get_stats_json-via-E.patch"
+    "0006-libflake-c-expose-eval-cache-AttrCursor-API-openEval.patch"
+    "0010-feat-libexpr-c-nix_eval_state_get_stats-lean-counter.patch"
+    "0011-fix-libexpr-c-read-counters-via-public-EvalState-get.patch"
+    "0012-perf-eval-cache-memoize-rooted-paths-and-batch-conte.patch"
+    "0013-style-apply-repo-clang-format-and-meson-format.patch"
+    "0014-fix-eval-cache-share-a-cache-file-between-concurrent-evaluators.patch"
+    "0015-daemon-delegate-cgroup-controllers-so-builds-expose-.patch"
+    "0016-libstore-name-build-cgroups-after-the-derivation-has.patch"
+    "0017-libstore-keep-build-statistics-in-DerivationTrampoli.patch"
+    "0018-libstore-report-cgroup-memory-io-and-oom-stats-in-Bu.patch"
+    "0019-libfetchers-check-that-a-source-copied-earlier-is-st.patch"
+    "0020-perf-libexpr-replay-a-failed-realisation-instead-of-building-it-again.patch"
+    "0021-feat-libexpr-let-the-embedder-realise-import-from-derivation.patch"
+    "0022-fix-eval-cache-evaluate-a-failed-attribute-again-ins.patch"
+  ];
+in
+((nixVersions.nixComponents_2_35.appendPatches patches).overrideScope (
+  final: prev: { withAWS = false; }
+)).nix-everything.overrideAttrs
+  (prev: {
+    strictDeps = true;
+    __structuredAttrs = true;
+    meta = prev.meta // {
+      description = "Nix-CI for Teams (patched Nix)";
+    };
+  })
diff --git a/pkgs/by-name/gr/gradient/package.nix b/pkgs/by-name/gr/gradient/package.nix
new file mode 100644
index 000000000000..cb6435c39c39
--- /dev/null
+++ b/pkgs/by-name/gr/gradient/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  gitMinimal,
+  libgit2,
+  libssh2,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  sqlite,
+  xz,
+  zlib,
+  zstd,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gradient";
+  version = "2.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "wavelens";
+    repo = "gradient";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Irz/EXv7qOqXkvNnaxvninWljRX6nM95YN/x6uIudX8=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/backend";
+
+  cargoHash = "sha256-new/QW/N6CCRbM48lrpHDNLk8sGjRAKFN6x5AL/3qKY=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    finalAttrs.passthru.nix
+    gitMinimal
+    libgit2
+    libssh2
+    openssl
+    sqlite
+    xz
+    zlib
+    zstd
+  ];
+
+  env = {
+    LIBGIT2_NO_VENDOR = 1;
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = 1;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  useNextest = true;
+  checkFeatures = [ "gradient-daemon/mock" ];
+  nativeCheckInputs = [ gitMinimal ];
+
+  # These tests need a store fixture built from hello's `.drv` closure.
+  cargoTestFlags = [
+    "--filterset"
+    "not (${
+      lib.concatMapStringsSep " | " (test: "test(${test})") [
+        "fakes::store_fixture::tests::"
+        "test_eval_closure_walk_empty_store"
+        "the_evaluators_are_released_before_the_closure_walk"
+        "pushes_batch_closure_before_reporting_it"
+        "a_known_dependency_is_neither_reported_nor_walked"
+        "test_eval_aborts_when_signal_set_before_start"
+        "abort_interrupts_a_running_nix_evaluation"
+        "test_eval_dependencies_match_fixture"
+        "a_root_is_walked_while_discovery_still_runs"
+        "the_evaluators_are_released_once_discovery_ends"
+        "attributes_on_a_derivation_yield_entry_points"
+      ]
+    })"
+  ];
+
+  passthru = {
+    frontend = callPackage ./frontend.nix { gradient = finalAttrs.finalPackage; };
+    nix = callPackage ./nix.nix { inherit (finalAttrs) src; };
+  };
+
+  meta = {
+    description = "Nix-CI for Teams";
+    homepage = "https://github.com/wavelens/gradient";
+    changelog = "https://github.com/wavelens/gradient/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ derdennisop ];
+    platforms = lib.platforms.linux;
+    mainProgram = "gradient-server";
+  };
+})
