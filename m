From: "different-error" <tundra.louse2584@eagereverest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nordvpn: add libtelio dependency
Date: Tue, 20 Oct 2026 13:49:21 +0000
Message-ID: <576413.patch.b2d593489c13@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413/commits/b2d593489c1368c6314557ac08d4b619b155067e
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- build libtelio 6.2.5 from NordSecurity/libtelio
- pin llt-proto to an unmerged rev that ships ens.proto

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/no/nordvpn/libtelio/default.nix  | 80 +++++++++++++++++++
 .../no/nordvpn/libtelio/libtelio.patch        | 11 +++
 .../no/nordvpn/libtelio/llt-proto-rev.patch   | 26 ++++++
 3 files changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/no/nordvpn/libtelio/default.nix
 create mode 100644 pkgs/by-name/no/nordvpn/libtelio/libtelio.patch
 create mode 100644 pkgs/by-name/no/nordvpn/libtelio/llt-proto-rev.patch

diff --git a/pkgs/by-name/no/nordvpn/libtelio/default.nix b/pkgs/by-name/no/nordvpn/libtelio/default.nix
new file mode 100644
index 000000000000..e58acaf86df7
--- /dev/null
+++ b/pkgs/by-name/no/nordvpn/libtelio/default.nix
@@ -0,0 +1,80 @@
+{
+  cmake,
+  fetchFromGitHub,
+  git,
+  lib,
+  libpcap,
+  llvmPackages,
+  pkg-config,
+  protobuf,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "libtelio";
+  version = "6.2.5";
+
+  src = fetchFromGitHub {
+    owner = "NordSecurity";
+    repo = "libtelio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I3Tph3NOj/swbCZGbIqr2l20TwDW0oOkf4DRGYOeqf0=";
+  };
+
+  nativeBuildInputs = [
+    cmake # needed by aws-lc-sys
+    git # needed by neptun
+    pkg-config
+    protobuf
+    rustPlatform.bindgenHook # needed by aws-lc-sys
+  ];
+
+  preBuild = ''
+    # use vendored AWS-LC instead of the one included in nixpkgs
+    unset AWS_LC_SYS_USE_SYSTEM
+  '';
+
+  buildInputs = [
+    llvmPackages.libclang.lib # needed by aws-lc-sys
+    libpcap # needed by neptun
+  ];
+
+  cargoHash = "sha256-Lk959Aa9zz+pDLxO/P98ZTSWTsZ2VQrFFsi1ExfS2QQ=";
+
+  # skip p2p network tests that won't run inside a nix sandbox
+  cargoTestFlags = [
+    "--"
+    "--skip=device::tests::test_default_features_when_provider_is_empty"
+    "--skip=device::tests::test_default_features_when_direct_is_empty"
+    "--skip=device::tests::test_enable_all_direct_features"
+  ];
+
+  patches = [
+    ./libtelio.patch
+  ];
+
+  cargoPatches = [
+    ./llt-proto-rev.patch
+  ];
+
+  postPatch = ''
+    patchShebangs test_runner.sh
+  '';
+
+  env = {
+    BYPASS_LLT_SECRETS = "1";
+  };
+
+  doCheck = true;
+
+  meta = {
+    description = "A P2P networking library used by NordVPN.";
+    homepage = "https://github.com/NordSecurity/libtelio";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      different-error
+      novalkun
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/no/nordvpn/libtelio/libtelio.patch b/pkgs/by-name/no/nordvpn/libtelio/libtelio.patch
new file mode 100644
index 000000000000..7d14eddf82d5
--- /dev/null
+++ b/pkgs/by-name/no/nordvpn/libtelio/libtelio.patch
@@ -0,0 +1,11 @@
+--- a/test_runner.sh
++++ b/test_runner.sh
+@@ -1,7 +1,3 @@
+ #!/usr/bin/env bash
+
+-if command -v sudo &> /dev/null; then
+-    sudo -E $@
+-else
+-    $@
+-fi
++$@
diff --git a/pkgs/by-name/no/nordvpn/libtelio/llt-proto-rev.patch b/pkgs/by-name/no/nordvpn/libtelio/llt-proto-rev.patch
new file mode 100644
index 000000000000..cf17fa9cb553
--- /dev/null
+++ b/pkgs/by-name/no/nordvpn/libtelio/llt-proto-rev.patch
@@ -0,0 +1,26 @@
+The llt-proto repo has an ens.proto file required by libtelio.
+The rust crate for llt-proto incorrectly does not contain that file.
+Use an unmerged PR change which fixes the broken rust crate.
+Note: https://github.com/NordSecurity/llt-proto/pull/2
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -2520,7 +2520,7 @@
+ [[package]]
+ name = "llt-proto"
+ version = "0.1.0"
+-source = "git+https://github.com/NordSecurity/llt-proto.git?tag=v1.0.0#4a9e79beebee837a7873636a164c88cf0971a4df"
++source = "git+https://github.com/NordSecurity/llt-proto.git?rev=2226e2bac38ac6f3343bf551308691f378608cd5#2226e2bac38ac6f3343bf551308691f378608cd5"
+ dependencies = [
+  "anyhow",
+  "prost",
+--- a/crates/telio-proto/Cargo.toml
++++ b/crates/telio-proto/Cargo.toml
+@@ -11,7 +11,7 @@
+
+ [dependencies]
+ http = "1.3.1"
+-llt-proto = { git = "https://github.com/NordSecurity/llt-proto.git", tag = "v1.0.0" }
++llt-proto = { git = "https://github.com/NordSecurity/llt-proto.git", rev = "2226e2bac38ac6f3343bf551308691f378608cd5" }
+ hyper-util.workspace = true
+ prost = "0.14.1"
+ protobuf = "3.7.2"
