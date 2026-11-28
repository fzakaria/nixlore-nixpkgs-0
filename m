From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zcash: remove
Date: Sat, 28 Nov 2026 16:55:04 +0000
Message-ID: <594634.patch.7a7d755e6406@nixpkgs.nixlore.dev>
In-Reply-To: <594634@nixpkgs.nixlore.dev>
References: <594634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594634/commits/7a7d755e6406885c5d269f76517a6a5f48f9097d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
(cherry picked from commit c7e8c88602b5d1748275f3be4b794794b1feeb5d)
---
 .../dont-use-custom-vendoring-logic.patch     |  16 ---
 pkgs/by-name/zc/zcash/package.nix             | 119 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 3 files changed, 1 insertion(+), 135 deletions(-)
 delete mode 100644 pkgs/by-name/zc/zcash/dont-use-custom-vendoring-logic.patch
 delete mode 100644 pkgs/by-name/zc/zcash/package.nix

diff --git a/pkgs/by-name/zc/zcash/dont-use-custom-vendoring-logic.patch b/pkgs/by-name/zc/zcash/dont-use-custom-vendoring-logic.patch
deleted file mode 100644
index 0096b4932293..000000000000
--- a/pkgs/by-name/zc/zcash/dont-use-custom-vendoring-logic.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/src/Makefile.am b/src/Makefile.am
-index 8b14284..e614755 100644
---- a/src/Makefile.am
-+++ b/src/Makefile.am
-@@ -121,10 +121,7 @@ else
- RUST_BUILD_OPTS += --locked --offline
- 
- CARGO_CONFIGURED = $(top_srcdir)/.cargo/.configured-for-offline
--$(CARGO_CONFIGURED): $(top_srcdir)/.cargo/config.offline
--	$(AM_V_at)rm -f $(top_srcdir)/.cargo/.configured-for-online
--	$(AM_V_at)cp $< $(top_srcdir)/.cargo/config
--	$(AM_V_at)echo "directory = \"$(RUST_VENDORED_SOURCES)\"" >>$(top_srcdir)/.cargo/config
-+$(CARGO_CONFIGURED):
- 	$(AM_V_at)touch $@
- endif
- if ENABLE_SHANI
diff --git a/pkgs/by-name/zc/zcash/package.nix b/pkgs/by-name/zc/zcash/package.nix
deleted file mode 100644
index 178a2ab0941c..000000000000
--- a/pkgs/by-name/zc/zcash/package.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  autoreconfHook,
-  boost,
-  cargo,
-  coreutils,
-  curl,
-  cxx-rs,
-  db62,
-  fetchFromGitHub,
-  gitMinimal,
-  hexdump,
-  lib,
-  libevent,
-  libsodium,
-  makeWrapper,
-  rustc,
-  rustPlatform,
-  pkg-config,
-  llvmPackages,
-  testers,
-  tl-expected,
-  utf8cpp,
-  util-linux,
-  zcash,
-  zeromq,
-}:
-let
-  stdenv = llvmPackages.stdenv;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zcash";
-  version = "5.4.2";
-
-  src = fetchFromGitHub {
-    owner = "zcash";
-    repo = "zcash";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-XGq/cYUo43FcpmRDO2YiNLCuEQLsTFLBFC4M1wM29l8=";
-  };
-
-  patches = [
-    # upstream has a custom way of specifying a cargo vendor-directory
-    # we'll remove that logic, since cargoSetupHook from nixpkgs works better
-    ./dont-use-custom-vendoring-logic.patch
-  ];
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-VBqasLpxqI4kr73Mr7OVuwb2OIhUwnY9CTyZZOyEElU=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    cargo
-    cxx-rs
-    gitMinimal
-    hexdump
-    makeWrapper
-    pkg-config
-    rustc
-    rustPlatform.cargoSetupHook
-  ];
-
-  buildInputs = [
-    boost
-    db62
-    libevent
-    libsodium
-    tl-expected
-    utf8cpp
-    zeromq
-  ];
-
-  env.CXXFLAGS = toString [
-    "-I${lib.getDev utf8cpp}/include/utf8cpp"
-    "-I${lib.getDev cxx-rs}/include"
-  ];
-
-  configureFlags = [
-    "--disable-tests"
-    "--with-boost-libdir=${lib.getLib boost}/lib"
-    "RUST_TARGET=${stdenv.hostPlatform.rust.rustcTargetSpec}"
-  ];
-
-  enableParallelBuilding = true;
-
-  # Requires hundreds of megabytes of zkSNARK parameters.
-  doCheck = false;
-
-  passthru.tests.version = testers.testVersion {
-    package = zcash;
-    command = "zcashd --version";
-    version = "v${zcash.version}";
-  };
-
-  postInstall = ''
-    wrapProgram $out/bin/zcash-fetch-params \
-        --set PATH ${
-          lib.makeBinPath [
-            coreutils
-            curl
-            util-linux
-          ]
-        }
-  '';
-
-  meta = {
-    description = "Peer-to-peer, anonymous electronic cash system";
-    homepage = "https://z.cash/";
-    maintainers = with lib.maintainers; [
-      tkerber
-      centromere
-    ];
-    license = lib.licenses.mit;
-
-    # https://github.com/zcash/zcash/issues/4405
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5f13c9cd87f4..e206768e51d5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3371,6 +3371,7 @@ mapAliases {
   zandronum-alpha-server = throw "'zandronum-alpha-server' has been removed as it was broken and the stable version has caught up"; # Added 2025-10-19
   zap-chip-gui = throw "the gui variant of zap-chip was removed as it was not really functional"; # Added 2026-05-30
   zbackup = throw "'zbackup' has been removed due to being unmaintained upstream"; # Added 2025-08-22
+  zcash = throw "'zcash' has been removed because zcashd reached end of life and was archived upstream"; # Added 2026-11-18
   zdoom = throw "'zdoom' has been removed as it was broken and unmaintained upstream. Consider using UZDoom instead."; # Added 2026-04-04
   zeal-qt5 = warnAlias "'zeal-qt5' has been removed from nixpkgs. Please use 'zeal' instead" zeal; # Added 2025-08-31
   zeal-qt6 = warnAlias "'zeal-qt6' has been renamed to 'zeal'" zeal; # Added 2025-08-31
