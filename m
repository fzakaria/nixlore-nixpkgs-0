From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vesktop: build libvesktop
Date: Wed, 29 Oct 2025 22:02:22 +0000
Message-ID: <456830.patch.369d9ccc203e@nixpkgs.nixlore.dev>
In-Reply-To: <456830@nixpkgs.nixlore.dev>
References: <456830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456830/commits/369d9ccc203e5105410ac78261b71b43d9e5d67a
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ve/vesktop/package.nix | 62 ++++++++++++++++++++++++++++-
 1 file changed, 61 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index d230d55e1cb2..b230b951c801 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -9,8 +9,11 @@
   copyDesktopItems,
   vencord,
   electron,
+  glib,
   libicns,
   pipewire,
+  pkg-config,
+  python3,
   libpulseaudio,
   autoPatchelfHook,
   pnpm_10,
@@ -44,6 +47,53 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Vn+Imarp1OTPfe/PoMgFHU5eWnye5Oa+qoGZaTxOUmU=";
   };
 
+  libvesktop = stdenv.mkDerivation (finalAttrs': {
+    pname = "libvesktop";
+    inherit (finalAttrs) version src;
+
+    sourceRoot = "${finalAttrs'.src.name}/packages/libvesktop";
+
+    pnpmDeps = pnpm_10.fetchDeps {
+      inherit (finalAttrs')
+        pname
+        version
+        src
+        sourceRoot
+        ;
+      fetcherVersion = 2;
+      hash = "sha256-0WlkDPoxTVWe4h22UBswwWHF513hBHpYjhbZNnHhiZQ=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      pnpm_10.configHook
+      python3
+    ];
+
+    buildInputs = [
+      glib
+      pkg-config
+    ];
+
+    env.npm_config_nodedir = nodejs;
+
+    buildPhase = ''
+      runHook preBuild
+
+      pnpm build
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm755 build/Release/vesktop.node $out/lib/vesktop/vesktop.node
+
+      runHook postInstall
+    '';
+  });
+
   nativeBuildInputs = [
     nodejs
     pnpm_10.configHook
@@ -77,6 +127,11 @@ stdenv.mkDerivation (finalAttrs: {
     }
   );
 
+  postPatch = ''
+    substituteInPlace scripts/build/build.mts \
+      --replace-fail "./packages/libvesktop/build/Release/vesktop.node" "$libvesktop/lib/vesktop/vesktop.node"
+  '';
+
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
   };
@@ -169,7 +224,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit (finalAttrs) pnpmDeps;
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "libvesktop"
+      ];
+    };
   };
 
   meta = {
