From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garage_3: init at v3.0.0-beta1
Date: Thu, 26 Nov 2026 01:45:07 +0000
Message-ID: <593390.patch.fa3fc4098ebc@nixpkgs.nixlore.dev>
In-Reply-To: <593390@nixpkgs.nixlore.dev>
References: <593390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593390/commits/fa3fc4098ebc9066264f0cccd6cf079d3a2908c6
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v3.0.0-beta1
---
 nixos/tests/all-tests.nix            |   4 +
 pkgs/by-name/ga/garage_2/package.nix |   2 +
 pkgs/by-name/ga/garage_3/package.nix | 113 +++++++++++++++++++++++++++
 3 files changed, 119 insertions(+)
 create mode 100644 pkgs/by-name/ga/garage_3/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 665615ca3806..9e856a0da582 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -738,6 +738,10 @@ in
     inherit runTest;
     package = pkgsLinux.garage_2;
   };
+  garage_3 = import ./garage {
+    inherit runTest;
+    package = pkgsLinux.garage_3;
+  };
   garm-incus = runTestOn [ "x86_64-linux" ] ./garm-incus.nix;
   gatus = runTest ./gatus.nix;
   gemstash = import ./gemstash.nix { inherit pkgs runTest; };
diff --git a/pkgs/by-name/ga/garage_2/package.nix b/pkgs/by-name/ga/garage_2/package.nix
index b0bda8147cb7..95b3247544d9 100644
--- a/pkgs/by-name/ga/garage_2/package.nix
+++ b/pkgs/by-name/ga/garage_2/package.nix
@@ -93,6 +93,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "S3-compatible object store for small self-hosted geo-distributed deployments";
     changelog = "https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/${finalAttrs.src.tag}";
diff --git a/pkgs/by-name/ga/garage_3/package.nix b/pkgs/by-name/ga/garage_3/package.nix
new file mode 100644
index 000000000000..69ff7a2a6dcf
--- /dev/null
+++ b/pkgs/by-name/ga/garage_3/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  installShellFiles,
+  libsodium,
+  pkg-config,
+  protobuf,
+  sqlite,
+  zstd,
+  cacert,
+  nix-update-script,
+  nixosTests,
+  stdenv,
+  garage-webadmin,
+  withWebAdmin ? true,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "garage";
+  version = "3.0.0-beta1";
+
+  src = fetchFromGitea {
+    domain = "git.deuxfleurs.fr";
+    owner = "Deuxfleurs";
+    repo = "garage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JGj64EZ5554tLUQcoNffC9zY0+Oc/pCoh46quSf+Lzk=";
+  };
+
+  cargoHash = "sha256-uuhBaSRUXJ7zkSI0jZtadfXhnMV7/vBwO0se/d88VdQ=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    protobuf
+    pkg-config
+  ];
+
+  buildInputs = [
+    libsodium
+    sqlite
+    zstd
+  ];
+
+  checkInputs = [
+    cacert
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  env = {
+    SODIUM_USE_PKG_CONFIG = true;
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  }
+  // lib.optionalAttrs withWebAdmin {
+    GARAGE_WEBADMIN_DIST = garage-webadmin.override {
+      npmBuildScript = "build:integrated";
+    };
+  };
+
+  # See https://git.deuxfleurs.fr/Deuxfleurs/garage/src/tag/v2.4.1/nix/compile.nix#L71-L78
+  # on version changes for checking if changes are required here
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "system-libs"
+    "consul-discovery"
+    "fjall"
+    "journald"
+    "k2v"
+    "kubernetes-discovery"
+    "lmdb"
+    "metrics"
+    "sqlite"
+    "syslog"
+    "telemetry-otlp"
+  ]
+  ++ lib.optional withWebAdmin "webadmin";
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd garage \
+      --bash <($out/bin/garage completions bash) \
+      --fish <($out/bin/garage completions fish) \
+      --zsh <($out/bin/garage completions zsh)
+  '';
+
+  passthru = {
+    tests = nixosTests."garage_${lib.versions.major finalAttrs.version}";
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "v(${lib.versions.major finalAttrs.version}\\.[0-9.]+)"
+      ];
+    };
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "S3-compatible object store for small self-hosted geo-distributed deployments";
+    changelog = "https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://garagehq.deuxfleurs.fr";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      nickcao
+      _0x4A6F
+      teutat3s
+      herbetom
+      anish
+    ];
+    mainProgram = "garage";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
