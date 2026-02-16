From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zcash: migrate to by-name
Date: Mon, 16 Feb 2026 15:40:38 +0000
Message-ID: <491082.patch.78f422f941e9@nixpkgs.nixlore.dev>
In-Reply-To: <491082@nixpkgs.nixlore.dev>
References: <491082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491082/commits/78f422f941e97b4e75cfd61a3ccf53464a184cfc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/zcash/default.nix             | 118 -----------------
 .../dont-use-custom-vendoring-logic.patch     |  16 ---
 .../dont-use-custom-vendoring-logic.patch     |  16 +++
 pkgs/by-name/zc/zcash/package.nix             | 120 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 136 insertions(+), 138 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/zcash/default.nix
 delete mode 100644 pkgs/applications/blockchains/zcash/dont-use-custom-vendoring-logic.patch
 create mode 100644 pkgs/by-name/zc/zcash/dont-use-custom-vendoring-logic.patch
 create mode 100644 pkgs/by-name/zc/zcash/package.nix

diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
deleted file mode 100644
index d195c38cdefa..000000000000
--- a/pkgs/applications/blockchains/zcash/default.nix
+++ /dev/null
@@ -1,118 +0,0 @@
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
-  stdenv,
-  testers,
-  tl-expected,
-  utf8cpp,
-  util-linux,
-  zcash,
-  zeromq,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zcash";
-  version = "5.4.2";
-
-  src = fetchFromGitHub {
-    owner = "zcash";
-    repo = "zcash";
-    rev = "v${finalAttrs.version}";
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
-      rht
-      tkerber
-      centromere
-    ];
-    license = lib.licenses.mit;
-
-    # https://github.com/zcash/zcash/issues/4405
-    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/applications/blockchains/zcash/dont-use-custom-vendoring-logic.patch b/pkgs/applications/blockchains/zcash/dont-use-custom-vendoring-logic.patch
deleted file mode 100644
index 0096b4932293..000000000000
--- a/pkgs/applications/blockchains/zcash/dont-use-custom-vendoring-logic.patch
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
diff --git a/pkgs/by-name/zc/zcash/dont-use-custom-vendoring-logic.patch b/pkgs/by-name/zc/zcash/dont-use-custom-vendoring-logic.patch
new file mode 100644
index 000000000000..0096b4932293
--- /dev/null
+++ b/pkgs/by-name/zc/zcash/dont-use-custom-vendoring-logic.patch
@@ -0,0 +1,16 @@
+diff --git a/src/Makefile.am b/src/Makefile.am
+index 8b14284..e614755 100644
+--- a/src/Makefile.am
++++ b/src/Makefile.am
+@@ -121,10 +121,7 @@ else
+ RUST_BUILD_OPTS += --locked --offline
+ 
+ CARGO_CONFIGURED = $(top_srcdir)/.cargo/.configured-for-offline
+-$(CARGO_CONFIGURED): $(top_srcdir)/.cargo/config.offline
+-	$(AM_V_at)rm -f $(top_srcdir)/.cargo/.configured-for-online
+-	$(AM_V_at)cp $< $(top_srcdir)/.cargo/config
+-	$(AM_V_at)echo "directory = \"$(RUST_VENDORED_SOURCES)\"" >>$(top_srcdir)/.cargo/config
++$(CARGO_CONFIGURED):
+ 	$(AM_V_at)touch $@
+ endif
+ if ENABLE_SHANI
diff --git a/pkgs/by-name/zc/zcash/package.nix b/pkgs/by-name/zc/zcash/package.nix
new file mode 100644
index 000000000000..35fabb48b3aa
--- /dev/null
+++ b/pkgs/by-name/zc/zcash/package.nix
@@ -0,0 +1,120 @@
+{
+  autoreconfHook,
+  boost,
+  cargo,
+  coreutils,
+  curl,
+  cxx-rs,
+  db62,
+  fetchFromGitHub,
+  gitMinimal,
+  hexdump,
+  lib,
+  libevent,
+  libsodium,
+  makeWrapper,
+  rustc,
+  rustPlatform,
+  pkg-config,
+  llvmPackages,
+  testers,
+  tl-expected,
+  utf8cpp,
+  util-linux,
+  zcash,
+  zeromq,
+}:
+let
+  stdenv = llvmPackages.stdenv;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zcash";
+  version = "5.4.2";
+
+  src = fetchFromGitHub {
+    owner = "zcash";
+    repo = "zcash";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-XGq/cYUo43FcpmRDO2YiNLCuEQLsTFLBFC4M1wM29l8=";
+  };
+
+  patches = [
+    # upstream has a custom way of specifying a cargo vendor-directory
+    # we'll remove that logic, since cargoSetupHook from nixpkgs works better
+    ./dont-use-custom-vendoring-logic.patch
+  ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-VBqasLpxqI4kr73Mr7OVuwb2OIhUwnY9CTyZZOyEElU=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    cargo
+    cxx-rs
+    gitMinimal
+    hexdump
+    makeWrapper
+    pkg-config
+    rustc
+    rustPlatform.cargoSetupHook
+  ];
+
+  buildInputs = [
+    boost
+    db62
+    libevent
+    libsodium
+    tl-expected
+    utf8cpp
+    zeromq
+  ];
+
+  env.CXXFLAGS = toString [
+    "-I${lib.getDev utf8cpp}/include/utf8cpp"
+    "-I${lib.getDev cxx-rs}/include"
+  ];
+
+  configureFlags = [
+    "--disable-tests"
+    "--with-boost-libdir=${lib.getLib boost}/lib"
+    "RUST_TARGET=${stdenv.hostPlatform.rust.rustcTargetSpec}"
+  ];
+
+  enableParallelBuilding = true;
+
+  # Requires hundreds of megabytes of zkSNARK parameters.
+  doCheck = false;
+
+  passthru.tests.version = testers.testVersion {
+    package = zcash;
+    command = "zcashd --version";
+    version = "v${zcash.version}";
+  };
+
+  postInstall = ''
+    wrapProgram $out/bin/zcash-fetch-params \
+        --set PATH ${
+          lib.makeBinPath [
+            coreutils
+            curl
+            util-linux
+          ]
+        }
+  '';
+
+  meta = {
+    description = "Peer-to-peer, anonymous electronic cash system";
+    homepage = "https://z.cash/";
+    maintainers = with lib.maintainers; [
+      rht
+      tkerber
+      centromere
+    ];
+    license = lib.licenses.mit;
+
+    # https://github.com/zcash/zcash/issues/4405
+    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3687b7d55d21..c8c01ff0d16a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11104,10 +11104,6 @@ with pkgs;
     withGui = false;
   };
 
-  zcash = callPackage ../applications/blockchains/zcash {
-    stdenv = llvmPackages.stdenv;
-  };
-
   beancount = with python3.pkgs; toPythonApplication beancount;
 
   beancount_2 = with python3.pkgs; toPythonApplication beancount_2;
