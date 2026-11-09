From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] garage_1, garage_2: move to pkgs/by-name
Date: Mon, 09 Nov 2026 10:00:32 +0000
Message-ID: <585360.patch.2f19487e739a@nixpkgs.nixlore.dev>
In-Reply-To: <585360@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360/commits/2f19487e739ac0a6bbe5d1e51cf73c54b8495c4d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ga/garage_1/package.nix      |  80 +++++++++++++
 pkgs/by-name/ga/garage_2/package.nix      | 103 +++++++++++++++++
 pkgs/tools/filesystems/garage/default.nix | 134 ----------------------
 pkgs/top-level/all-packages.nix           |   5 -
 4 files changed, 183 insertions(+), 139 deletions(-)
 create mode 100644 pkgs/by-name/ga/garage_1/package.nix
 create mode 100644 pkgs/by-name/ga/garage_2/package.nix
 delete mode 100644 pkgs/tools/filesystems/garage/default.nix

diff --git a/pkgs/by-name/ga/garage_1/package.nix b/pkgs/by-name/ga/garage_1/package.nix
new file mode 100644
index 000000000000..32b8c41c5f56
--- /dev/null
+++ b/pkgs/by-name/ga/garage_1/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  libsodium,
+  pkg-config,
+  protobuf,
+  sqlite,
+  zstd,
+  cacert,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "garage";
+  version = "1.3.1";
+
+  src = fetchFromGitea {
+    domain = "git.deuxfleurs.fr";
+    owner = "Deuxfleurs";
+    repo = "garage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wkCnJmbulnhzwHvzdpzh9MRceOzmPdhOogffwhqNGPg=";
+  };
+
+  cargoHash = "sha256-jfYe2A6zkVgTLrWBDbahICSKCRO3FwsBPNSVFapH0Rs=";
+
+  nativeBuildInputs = [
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
+  };
+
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
+  ];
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
+    knownVulnerabilities = [ "Garage version ${finalAttrs.version} is EOL" ];
+    mainProgram = "garage";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/ga/garage_2/package.nix b/pkgs/by-name/ga/garage_2/package.nix
new file mode 100644
index 000000000000..2cb70c52998a
--- /dev/null
+++ b/pkgs/by-name/ga/garage_2/package.nix
@@ -0,0 +1,103 @@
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
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "garage";
+  version = "2.5.0";
+
+  src = fetchFromGitea {
+    domain = "git.deuxfleurs.fr";
+    owner = "Deuxfleurs";
+    repo = "garage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5jWgH+hi0Ouqszapw00KOBHFjxlV/y4T7IB22IRaEHE=";
+  };
+
+  cargoHash = "sha256-xk1lMNnGp4qWK7BvgdUKIvc+cR5HDw0GFfV6q64yMso=";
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
+  ];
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
diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
deleted file mode 100644
index 00a4ca600fe7..000000000000
--- a/pkgs/tools/filesystems/garage/default.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitea,
-  fetchpatch2,
-  installShellFiles,
-  libsodium,
-  pkg-config,
-  protobuf,
-  sqlite,
-  zstd,
-  cacert,
-  nix-update-script,
-  nixosTests,
-  stdenv,
-}:
-let
-  generic =
-    {
-      version,
-      hash,
-      cargoHash,
-      cargoPatches ? [ ],
-      eol ? false,
-      broken ? false,
-    }:
-    rustPlatform.buildRustPackage {
-      pname = "garage";
-      inherit version;
-
-      src = fetchFromGitea {
-        domain = "git.deuxfleurs.fr";
-        owner = "Deuxfleurs";
-        repo = "garage";
-        tag = "v${version}";
-        inherit hash;
-      };
-
-      inherit cargoHash cargoPatches;
-
-      nativeBuildInputs = [
-        installShellFiles
-        protobuf
-        pkg-config
-      ];
-
-      buildInputs = [
-        libsodium
-        sqlite
-        zstd
-      ];
-
-      checkInputs = [
-        cacert
-      ];
-
-      __darwinAllowLocalNetworking = true;
-
-      env = {
-        SODIUM_USE_PKG_CONFIG = true;
-        LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
-        ZSTD_SYS_USE_PKG_CONFIG = true;
-      };
-
-      # See https://git.deuxfleurs.fr/Deuxfleurs/garage/src/tag/v2.4.1/nix/compile.nix#L71-L78
-      # on version changes for checking if changes are required here
-      buildNoDefaultFeatures = true;
-      buildFeatures = [
-        "system-libs"
-        "consul-discovery"
-        "fjall"
-        "journald"
-        "k2v"
-        "kubernetes-discovery"
-        "lmdb"
-        "metrics"
-        "sqlite"
-        "syslog"
-        "telemetry-otlp"
-      ];
-
-      postInstall =
-        lib.optionalString
-          ((lib.versionAtLeast version "2.3.0") && (stdenv.buildPlatform.canExecute stdenv.hostPlatform))
-          ''
-            installShellCompletion --cmd garage \
-              --bash <($out/bin/garage completions bash) \
-              --fish <($out/bin/garage completions fish) \
-              --zsh <($out/bin/garage completions zsh)
-          '';
-
-      passthru = {
-        tests = nixosTests."garage_${lib.versions.major version}";
-        updateScript = nix-update-script {
-          extraArgs = [
-            "--version-regex"
-            "v(${lib.versions.major version}\\.[0-9.]+)"
-          ];
-        };
-      };
-
-      meta = {
-        description = "S3-compatible object store for small self-hosted geo-distributed deployments";
-        changelog = "https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v${version}";
-        homepage = "https://garagehq.deuxfleurs.fr";
-        license = lib.licenses.agpl3Only;
-        maintainers = with lib.maintainers; [
-          nickcao
-          _0x4A6F
-          teutat3s
-          herbetom
-          anish
-        ];
-        knownVulnerabilities = (lib.optional eol "Garage version ${version} is EOL");
-        inherit broken;
-        mainProgram = "garage";
-        platforms = lib.platforms.linux ++ lib.platforms.darwin;
-      };
-    };
-in
-{
-  garage_1 = generic {
-    version = "1.3.1";
-    hash = "sha256-wkCnJmbulnhzwHvzdpzh9MRceOzmPdhOogffwhqNGPg=";
-    cargoHash = "sha256-jfYe2A6zkVgTLrWBDbahICSKCRO3FwsBPNSVFapH0Rs=";
-    eol = true;
-  };
-
-  garage_2 = generic {
-    version = "2.5.0";
-    hash = "sha256-5jWgH+hi0Ouqszapw00KOBHFjxlV/y4T7IB22IRaEHE=";
-    cargoHash = "sha256-xk1lMNnGp4qWK7BvgdUKIvc+cR5HDw0GFfV6q64yMso=";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 901036b7eb87..dcf3c2105d69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1890,11 +1890,6 @@ with pkgs;
     mkFranzDerivation = callPackage ../applications/networking/instant-messengers/franz/generic.nix { };
   };
 
-  inherit (callPackages ../tools/filesystems/garage { })
-    garage_1
-    garage_2
-    ;
-
   gaugePlugins = recurseIntoAttrs (callPackage ../by-name/ga/gauge/plugins { });
 
   gawd = python3Packages.toPythonApplication python3Packages.gawd;
