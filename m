From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rosenpass{,-tools}: move to by-name
Date: Wed, 27 Aug 2025 19:42:16 +0000
Message-ID: <437638.patch.65ed07be878f@nixpkgs.nixlore.dev>
In-Reply-To: <437638@nixpkgs.nixlore.dev>
References: <437638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437638/commits/65ed07be878f0352aea24ba4b8107c148ee73c4c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ro/rosenpass-tools/package.nix | 42 +++++++++++++
 pkgs/by-name/ro/rosenpass/package.nix       | 69 +++++++++++++++++++++
 pkgs/tools/networking/rosenpass/default.nix | 67 --------------------
 pkgs/tools/networking/rosenpass/tools.nix   | 40 ------------
 pkgs/top-level/all-packages.nix             |  4 --
 5 files changed, 111 insertions(+), 111 deletions(-)
 create mode 100644 pkgs/by-name/ro/rosenpass-tools/package.nix
 create mode 100644 pkgs/by-name/ro/rosenpass/package.nix
 delete mode 100644 pkgs/tools/networking/rosenpass/default.nix
 delete mode 100644 pkgs/tools/networking/rosenpass/tools.nix

diff --git a/pkgs/by-name/ro/rosenpass-tools/package.nix b/pkgs/by-name/ro/rosenpass-tools/package.nix
new file mode 100644
index 000000000000..a9c40631aae2
--- /dev/null
+++ b/pkgs/by-name/ro/rosenpass-tools/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  installShellFiles,
+  coreutils,
+  findutils,
+  gawk,
+  rosenpass,
+  wireguard-tools,
+}:
+stdenv.mkDerivation {
+  inherit (rosenpass) version src;
+  pname = "rosenpass-tools";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  postInstall = ''
+    install -D $src/rp $out/bin/rp
+    installManPage $src/doc/rp.1
+    wrapProgram $out/bin/rp \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          findutils
+          gawk
+          rosenpass
+          wireguard-tools
+        ]
+      }
+  '';
+
+  meta = rosenpass.meta // {
+    description = "Rosenpass tool `rp`, which is a script that wraps the `rosenpass` binary";
+    mainProgram = "rp";
+  };
+}
diff --git a/pkgs/by-name/ro/rosenpass/package.nix b/pkgs/by-name/ro/rosenpass/package.nix
new file mode 100644
index 000000000000..836b448005cc
--- /dev/null
+++ b/pkgs/by-name/ro/rosenpass/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  installShellFiles,
+  pkg-config,
+  libsodium,
+  nixosTests,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rosenpass";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "rosenpass";
+    repo = "rosenpass";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fQIeKGyTkFWUV9M1o256G4U1Os5OlVsRZu+5olEkbD4=";
+  };
+
+  cargoHash = "sha256-vx6kSdDOXiIp2626yKVieDuS9DD5/wKyXutMiKMKn24=";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake # for oqs build in the oqs-sys crate
+    installShellFiles
+    pkg-config
+    rustPlatform.bindgenHook # for C-bindings in the crypto libs
+  ];
+
+  buildInputs = [ libsodium ];
+
+  # nix defaults to building for aarch64 _without_ the armv8-a
+  # crypto extensions, but liboqs depends on these
+  preBuild = lib.optionalString stdenv.hostPlatform.isAarch64 ''
+    NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -march=armv8-a+crypto"
+  '';
+
+  postInstall = ''
+    installManPage doc/rosenpass.1
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) rosenpass; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Build post-quantum-secure VPNs with WireGuard";
+    homepage = "https://rosenpass.eu/";
+    license = with lib.licenses; [
+      mit # or
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ wucke13 ];
+    teams = with lib.teams; [ ngi ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+    mainProgram = "rosenpass";
+  };
+})
diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
deleted file mode 100644
index e0fe37b334f0..000000000000
--- a/pkgs/tools/networking/rosenpass/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  nixosTests,
-  rustPlatform,
-  stdenv,
-  installShellFiles,
-  cmake,
-  libsodium,
-  pkg-config,
-  nix-update-script,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "rosenpass";
-  version = "0.2.2";
-
-  src = fetchFromGitHub {
-    owner = "rosenpass";
-    repo = "rosenpass";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-fQIeKGyTkFWUV9M1o256G4U1Os5OlVsRZu+5olEkbD4=";
-  };
-
-  cargoHash = "sha256-vx6kSdDOXiIp2626yKVieDuS9DD5/wKyXutMiKMKn24=";
-
-  nativeBuildInputs = [
-    cmake # for oqs build in the oqs-sys crate
-    pkg-config
-    rustPlatform.bindgenHook # for C-bindings in the crypto libs
-    installShellFiles
-  ];
-
-  buildInputs = [ libsodium ];
-
-  # nix defaults to building for aarch64 _without_ the armv8-a
-  # crypto extensions, but liboqs depends on these
-  preBuild = lib.optionalString stdenv.hostPlatform.isAarch64 ''
-    NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -march=armv8-a+crypto"
-  '';
-
-  postInstall = ''
-    installManPage doc/rosenpass.1
-  '';
-
-  passthru = {
-    tests = { inherit (nixosTests) rosenpass; };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Build post-quantum-secure VPNs with WireGuard";
-    homepage = "https://rosenpass.eu/";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
-    maintainers = with lib.maintainers; [ wucke13 ];
-    teams = with lib.teams; [ ngi ];
-    platforms = [
-      "aarch64-darwin"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "x86_64-linux"
-    ];
-    mainProgram = "rosenpass";
-  };
-})
diff --git a/pkgs/tools/networking/rosenpass/tools.nix b/pkgs/tools/networking/rosenpass/tools.nix
deleted file mode 100644
index cd197264491f..000000000000
--- a/pkgs/tools/networking/rosenpass/tools.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  installShellFiles,
-  coreutils,
-  findutils,
-  gawk,
-  rosenpass,
-  wireguard-tools,
-}:
-stdenv.mkDerivation {
-  inherit (rosenpass) version src;
-  pname = "rosenpass-tools";
-
-  nativeBuildInputs = [
-    makeWrapper
-    installShellFiles
-  ];
-
-  postInstall = ''
-    install -D $src/rp $out/bin/rp
-    installManPage $src/doc/rp.1
-    wrapProgram $out/bin/rp \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          findutils
-          gawk
-          rosenpass
-          wireguard-tools
-        ]
-      }
-  '';
-
-  meta = rosenpass.meta // {
-    description = "Rosenpass tool `rp`, which is a script that wraps the `rosenpass` binary";
-    mainProgram = "rp";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d659083ebca..c3090a3ef5b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4195,10 +4195,6 @@ with pkgs;
     inherit (python3Packages) sphinx;
   };
 
-  rosenpass = callPackage ../tools/networking/rosenpass { };
-
-  rosenpass-tools = callPackage ../tools/networking/rosenpass/tools.nix { };
-
   rpm = callPackage ../tools/package-management/rpm {
     lua = lua5_4;
   };
