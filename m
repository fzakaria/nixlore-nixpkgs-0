From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lima, lima-additional-guestagents: share source
Date: Wed, 27 Aug 2025 09:19:59 +0000
Message-ID: <437460.patch.900ebdb9e482@nixpkgs.nixlore.dev>
In-Reply-To: <437460@nixpkgs.nixlore.dev>
References: <437460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437460/commits/900ebdb9e482bdfc63f8231d93a058d4836e7ae9
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lima-additional-guestagents/package.nix   | 91 -------------------
 .../li/lima/additional-guestagents.nix        | 80 ++++++++++++++++
 pkgs/by-name/li/lima/package.nix              | 19 ++--
 pkgs/by-name/li/lima/source.nix               | 19 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 109 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/by-name/li/lima-additional-guestagents/package.nix
 create mode 100644 pkgs/by-name/li/lima/additional-guestagents.nix
 create mode 100644 pkgs/by-name/li/lima/source.nix

diff --git a/pkgs/by-name/li/lima-additional-guestagents/package.nix b/pkgs/by-name/li/lima-additional-guestagents/package.nix
deleted file mode 100644
index 2733e990996d..000000000000
--- a/pkgs/by-name/li/lima-additional-guestagents/package.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
-  apple-sdk_15,
-  findutils,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "lima-additional-guestagents";
-  version = "1.2.1";
-
-  src = fetchFromGitHub {
-    owner = "lima-vm";
-    repo = "lima";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-90fFsS5jidaovE2iqXfe4T2SgZJz6ScOwPPYxCsCk/k=";
-  };
-
-  vendorHash = "sha256-8S5tAL7GY7dxNdyC+WOrOZ+GfTKTSX84sG8WcSec2Os=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_15
-  ];
-
-  buildPhase =
-    let
-      makeFlags = [
-        "VERSION=v${finalAttrs.version}"
-        "CC=${stdenv.cc.targetPrefix}cc"
-      ];
-    in
-    ''
-      runHook preBuild
-
-      make ${lib.escapeShellArgs makeFlags} additional-guestagents
-
-      runHook postBuild
-    '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -r _output/* $out
-
-    runHook postInstall
-  '';
-
-  nativeInstallCheckInputs = [
-    findutils
-  ];
-  doInstallCheck = true;
-
-  # Guest agents for the host's architecture are only in the "lima" package. So, we can't test this by running the binary.
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    [[ "$(find "$out/share" -type f -name 'lima-guestagent.Linux-*.gz' | wc -l)" -ge 5 ]]
-
-    runHook postInstallCheck
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    homepage = "https://github.com/lima-vm/lima";
-    description = "Lima Guest Agents for emulating non-native architectures";
-    longDescription = ''
-      This package should only be used when your guest's architecture differs from the host's.
-
-      To enable its functionality in `limactl`, set `withAdditionalGuestAgents = true` in the `lima` package:
-      ```nix
-      pkgs.lima.override {
-        withAdditionalGuestAgents = true;
-      }
-      ```
-
-      Typically, you won't need to directly add this package to your *.nix files.
-    '';
-    changelog = "https://github.com/lima-vm/lima/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      kachick
-    ];
-  };
-})
diff --git a/pkgs/by-name/li/lima/additional-guestagents.nix b/pkgs/by-name/li/lima/additional-guestagents.nix
new file mode 100644
index 000000000000..ad80a7aad745
--- /dev/null
+++ b/pkgs/by-name/li/lima/additional-guestagents.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  callPackage,
+  apple-sdk_15,
+  findutils,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lima-additional-guestagents";
+
+  # Because agents must use the same version as lima, lima's updateScript should also update the shared src.
+  # nixpkgs-update: no auto update
+  inherit (callPackage ./source.nix { }) version src vendorHash;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+  ];
+
+  buildPhase =
+    let
+      makeFlags = [
+        "VERSION=v${finalAttrs.version}"
+        "CC=${stdenv.cc.targetPrefix}cc"
+      ];
+    in
+    ''
+      runHook preBuild
+
+      make ${lib.escapeShellArgs makeFlags} additional-guestagents
+
+      runHook postBuild
+    '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r _output/* $out
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    findutils
+  ];
+  doInstallCheck = true;
+
+  # Guest agents for the host's architecture are only in the "lima" package. So, we can't test this by running the binary.
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    [[ "$(find "$out/share" -type f -name 'lima-guestagent.Linux-*.gz' | wc -l)" -ge 5 ]]
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    homepage = "https://github.com/lima-vm/lima";
+    description = "Lima Guest Agents for emulating non-native architectures";
+    longDescription = ''
+      This package should only be used when your guest's architecture differs from the host's.
+
+      To enable its functionality in `limactl`, set `withAdditionalGuestAgents = true` in the `lima` package:
+      ```nix
+      pkgs.lima.override {
+        withAdditionalGuestAgents = true;
+      }
+      ```
+
+      Typically, you won't need to directly add this package to your *.nix files.
+    '';
+    changelog = "https://github.com/lima-vm/lima/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
index 12ff0ee0705e..377a20665201 100644
--- a/pkgs/by-name/li/lima/package.nix
+++ b/pkgs/by-name/li/lima/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
-  fetchFromGitHub,
+  callPackage,
   installShellFiles,
   qemu,
   darwin,
@@ -22,16 +22,8 @@
 
 buildGoModule (finalAttrs: {
   pname = "lima";
-  version = "1.2.1";
 
-  src = fetchFromGitHub {
-    owner = "lima-vm";
-    repo = "lima";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-90fFsS5jidaovE2iqXfe4T2SgZJz6ScOwPPYxCsCk/k=";
-  };
-
-  vendorHash = "sha256-8S5tAL7GY7dxNdyC+WOrOZ+GfTKTSX84sG8WcSec2Os=";
+  inherit (callPackage ./source.nix { }) version src vendorHash;
 
   nativeBuildInputs = [
     makeWrapper
@@ -159,7 +151,12 @@ buildGoModule (finalAttrs: {
         };
       };
 
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--override-filename"
+        ./source.nix
+      ];
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/li/lima/source.nix b/pkgs/by-name/li/lima/source.nix
new file mode 100644
index 000000000000..aa1134c22f91
--- /dev/null
+++ b/pkgs/by-name/li/lima/source.nix
@@ -0,0 +1,19 @@
+{
+  fetchFromGitHub,
+}:
+
+let
+  version = "1.2.1";
+in
+{
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "lima-vm";
+    repo = "lima";
+    tag = "v${version}";
+    hash = "sha256-90fFsS5jidaovE2iqXfe4T2SgZJz6ScOwPPYxCsCk/k=";
+  };
+
+  vendorHash = "sha256-8S5tAL7GY7dxNdyC+WOrOZ+GfTKTSX84sG8WcSec2Os=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd93bce55693..66d97faa35c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5433,6 +5433,8 @@ with pkgs;
     withQt = true;
   };
 
+  lima-additional-guestagents = callPackage ../by-name/li/lima/additional-guestagents.nix { };
+
   lld = llvmPackages.lld;
   lld_12 = llvmPackages_12.lld;
   lld_13 = llvmPackages_13.lld;
