From: =?utf-8?q?Henrik_Sj=C3=B6strand?= <henrik@sjostrand.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jix: init at 0.1.0
Date: Mon, 09 Nov 2026 09:47:04 +0000
Message-ID: <585345.patch.1dc372629fed@nixpkgs.nixlore.dev>
In-Reply-To: <585345@nixpkgs.nixlore.dev>
References: <585345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585345/commits/1dc372629fed3d4b3d8e0c140d1bafb32d41d438
X-GitHub-Login: hencjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the full Nix-backed CLI with the nixpkgs Nix 2.34.9 libraries and keep the native version gate exact. Retain the original release source for project initialization and run the pinned Maven compatibility gate offline during checks.

Assisted-by: OpenAI Codex (gpt-6.1-sol)
---
 pkgs/by-name/ji/jix/native-nix-2.34.9.patch |   6 ++
 pkgs/by-name/ji/jix/oracle.nix              |  28 ++++++
 pkgs/by-name/ji/jix/package.nix             | 100 ++++++++++++++++++++
 3 files changed, 134 insertions(+)
 create mode 100644 pkgs/by-name/ji/jix/native-nix-2.34.9.patch
 create mode 100644 pkgs/by-name/ji/jix/oracle.nix
 create mode 100644 pkgs/by-name/ji/jix/package.nix

diff --git a/pkgs/by-name/ji/jix/native-nix-2.34.9.patch b/pkgs/by-name/ji/jix/native-nix-2.34.9.patch
new file mode 100644
index 000000000000..8d4034f71c8a
--- /dev/null
+++ b/pkgs/by-name/ji/jix/native-nix-2.34.9.patch
@@ -0,0 +1,6 @@
+diff --git a/crates/jix-nix/nix-version b/crates/jix-nix/nix-version
+--- a/crates/jix-nix/nix-version
++++ b/crates/jix-nix/nix-version
+@@ -1 +1 @@
+-2.34.8
++2.34.9
diff --git a/pkgs/by-name/ji/jix/oracle.nix b/pkgs/by-name/ji/jix/oracle.nix
new file mode 100644
index 000000000000..445bb6996f43
--- /dev/null
+++ b/pkgs/by-name/ji/jix/oracle.nix
@@ -0,0 +1,28 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  jdk21,
+  jixSource,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "jix-maven-oracle";
+  version = "3.9.11";
+
+  src = fetchurl {
+    url = "https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.11/apache-maven-3.9.11-bin.tar.gz";
+    hash = "sha256-S3GVtqT1yBr0wCEmd6Mu6BQ2Q0AbxuHoQS5rBuqCvqw=";
+  };
+
+  dontUnpack = true;
+  nativeBuildInputs = [ jdk21 ];
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    tar -xzf "$src" -C "$out"
+    cp ${jixSource}/tools/oracle/Oracle.java Oracle.java
+    javac --release 21 \
+      -cp "$out/apache-maven-3.9.11/lib/*:$out/apache-maven-3.9.11/boot/*" \
+      -d "$out" Oracle.java
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/ji/jix/package.nix b/pkgs/by-name/ji/jix/package.nix
new file mode 100644
index 000000000000..0d99fe9767aa
--- /dev/null
+++ b/pkgs/by-name/ji/jix/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  callPackage,
+  nixVersions,
+  nixDependencies,
+  makeWrapper,
+  pkg-config,
+  curl,
+  jdk21,
+  bash,
+  python3,
+  testers,
+}:
+let
+  nix = nixVersions.nix_2_34;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jix";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "hencjo";
+    repo = "jix";
+    tag = "jix-v${finalAttrs.version}";
+    hash = "sha256-R5Ees9vhHLW4CRtscVzXaN90DZLIF50/NKYBtIgHBWI=";
+  };
+
+  cargoHash = "sha256-Q3ocPq+KVpQrKavzISFvmTrxoGWzYJGolN58o7b3I6Q=";
+
+  # Keep the native ABI check exact, rather than accepting arbitrary Nix versions.
+  # This affects the build copy, not the original release source used by init.
+  patches = [ ./native-nix-2.34.9.patch ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+  buildInputs = [
+    nix.dev
+    nixDependencies.boost
+    nixDependencies.boehmgc
+  ];
+
+  env = {
+    # init imports the original release's flake and its committed tooling pins.
+    JIX_FLAKE_SOURCE = "path:${finalAttrs.src}";
+    JIX_ORACLE_HOME = callPackage ./oracle.nix { jixSource = finalAttrs.src; };
+  };
+
+  postPatch = ''
+    patchShebangs tools/oracle/run.sh
+  '';
+
+  cargoTestFlags = [ "--workspace" ];
+  nativeCheckInputs = [
+    jdk21
+    bash
+    python3
+    curl
+  ];
+  postCheck = ''
+    (cd fixtures/published && sha256sum --check SHA256SUMS)
+    python3 -B tools/test_differential.py
+    cargo test --workspace --locked --offline --test differential -- --ignored
+    cargo test -p jix --locked --offline --test matrix matrix_maven_parity -- --ignored
+  '';
+
+  postInstall = ''
+    install -Dm644 LICENSE "$out/share/licenses/jix/LICENSE"
+    wrapProgram "$out/bin/jix" --prefix PATH : ${lib.makeBinPath [ curl ]}
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    test "$("$out/bin/jix" --version)" = "jix ${finalAttrs.version}"
+    "$out/bin/jix" --help > /dev/null
+    "$out/bin/jix" migrate --guide > guide.md
+    test -s guide.md
+    runHook postInstallCheck
+  '';
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  meta = {
+    description = "Nix-native Java dependencies and builds";
+    homepage = "https://github.com/hencjo/jix";
+    changelog = "https://github.com/hencjo/jix/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.hencjo ];
+    mainProgram = "jix";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
