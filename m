From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libtelio: init at 6.2.4
Date: Sat, 19 Sep 2026 00:17:36 +0000
Message-ID: <564752.patch.977e797f5c75@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752/commits/977e797f5c75cfed61113d2707f0e55f51c69d3f
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native (Rust) meshnet library consumed by nordvpn-linux's cgo
bindings (github.com/NordSecurity/libtelio-go, already vendored as a
Go dependency). Version must stay in lockstep with LIBTELIO_VERSION
in nordvpn-linux's lib-versions.env, hence "nixpkgs-update: no auto
update".

Co-authored-by: different-error <tundra.louse2584@eagereverest.com>
Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
---
 pkgs/by-name/li/libtelio/libtelio.patch      |  11 ++
 pkgs/by-name/li/libtelio/llt-proto-rev.patch |  26 +++++
 pkgs/by-name/li/libtelio/package.nix         | 112 +++++++++++++++++++
 3 files changed, 149 insertions(+)
 create mode 100644 pkgs/by-name/li/libtelio/libtelio.patch
 create mode 100644 pkgs/by-name/li/libtelio/llt-proto-rev.patch
 create mode 100644 pkgs/by-name/li/libtelio/package.nix

diff --git a/pkgs/by-name/li/libtelio/libtelio.patch b/pkgs/by-name/li/libtelio/libtelio.patch
new file mode 100644
index 000000000000..7d14eddf82d5
--- /dev/null
+++ b/pkgs/by-name/li/libtelio/libtelio.patch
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
diff --git a/pkgs/by-name/li/libtelio/llt-proto-rev.patch b/pkgs/by-name/li/libtelio/llt-proto-rev.patch
new file mode 100644
index 000000000000..cf17fa9cb553
--- /dev/null
+++ b/pkgs/by-name/li/libtelio/llt-proto-rev.patch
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
diff --git a/pkgs/by-name/li/libtelio/package.nix b/pkgs/by-name/li/libtelio/package.nix
new file mode 100644
index 000000000000..53f78302b553
--- /dev/null
+++ b/pkgs/by-name/li/libtelio/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  gitMinimal,
+  libpcap,
+  llvmPackages,
+  protobuf,
+  python3,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "libtelio";
+  # nixpkgs-update: no auto update
+  version = "6.2.4"; # keep in sync with LIBTELIO_VERSION in nordvpn-linux's lib-versions.env
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NordSecurity";
+    repo = "libtelio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mnGVkTfpHiig+FnXQivIP+d0AYWZ6z2wu6XcQHP0p1E=";
+    # pulls in 3rd-party/rust_build_utils, referenced from build.rs
+    fetchSubmodules = true;
+  };
+
+  # skip git-secrets pre-commit-hook
+  env.BYPASS_LLT_SECRETS = "1";
+
+  # llt-proto's published crate is missing a .proto file its build.rs needs
+  cargoPatches = [
+    ./llt-proto-rev.patch
+  ];
+
+  # do not re-exec with sudo
+  patches = [
+    ./libtelio.patch
+  ];
+
+  postPatch = ''
+    patchShebangs test_runner.sh
+  '';
+
+  cargoHash = "sha256-9sbWBAo+Ok+2g9srI/loN1Rwv75Qi5xFCmJHBooekKs=";
+
+  nativeBuildInputs = [
+    cmake # required for aws-lc-sys
+    gitMinimal # required for neptun, falls back to empty string
+    protobuf # required for llt-proto
+    python3
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    llvmPackages.libclang.lib
+    libpcap
+  ];
+
+  # avoid building the unrelated clis/* workspace members
+  buildAndTestSubdir = ".";
+  cargoBuildFlags = [
+    "-p"
+    "telio"
+  ];
+
+  cargoTestFlags = [
+    "--"
+    "--skip=device::tests::test_default_features_when_provider_is_empty"
+    "--skip=device::tests::test_default_features_when_direct_is_empty"
+    "--skip=device::tests::test_enable_all_direct_features"
+  ];
+
+  doCheck = true;
+
+  # save shared object before cargo test relinks it with a test only variant
+  postBuild = ''
+    install -Dm755 "$(find target -name libtelio.so -path '*/release/*' | head -1)" "$TMPDIR/libtelio.so"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 "$TMPDIR/libtelio.so" -t $out/lib
+    runHook postInstall
+  '';
+
+  # telio_utils::git::version_tag() reads the version from a fixed offset
+  postFixup = ''
+    python3 -c "
+    path = '$out/lib/libtelio.so'
+    placeholder = b'VERSION_PLACEHOLDER' + b'@' * 109 + b'\0'
+    assert len(placeholder) == 129
+    new = ('${finalAttrs.version}'.encode() + b'\0' * 129)[:129]
+    with open(path, 'r+b') as f:
+      data = f.read()
+      assert data.count(placeholder) == 1
+      f.seek(0)
+      f.write(data.replace(placeholder, new))
+    "
+  '';
+
+  meta = {
+    description = "Native meshnet library used by NordVPN's meshnet feature";
+    homepage = "https://github.com/NordSecurity/libtelio";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      different-error
+      novalkun
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
