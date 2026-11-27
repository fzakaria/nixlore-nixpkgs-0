From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] garage-webadmin: init at v0.2.2
Date: Fri, 27 Nov 2026 19:44:52 +0000
Message-ID: <594323.patch.853d86634713@nixpkgs.nixlore.dev>
In-Reply-To: <594323@nixpkgs.nixlore.dev>
References: <594323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594323/commits/853d86634713b9ebb817f96db0e601db8d8f6b94
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anish Pallati <i@anish.land>
(cherry picked from commit 5f63715c7e25f53594aa4bb8d1a44f8fd58c39fe)
---
 pkgs/by-name/ga/garage-webadmin/package.nix | 53 +++++++++++++++++++++
 pkgs/by-name/ga/garage_2/package.nix        | 10 +++-
 2 files changed, 62 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ga/garage-webadmin/package.nix

diff --git a/pkgs/by-name/ga/garage-webadmin/package.nix b/pkgs/by-name/ga/garage-webadmin/package.nix
new file mode 100644
index 000000000000..bb420d2696a6
--- /dev/null
+++ b/pkgs/by-name/ga/garage-webadmin/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitea,
+  nix-update-script,
+  npmBuildScript ? "build",
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "garage-webadmin";
+  version = "0.2.3";
+
+  src = fetchFromGitea {
+    domain = "git.deuxfleurs.fr";
+    owner = "Deuxfleurs";
+    repo = "garage-webadmin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hTqlI70P/zAvhbfPYvQYNzXXGrSiRKcIqJlV4WrFI5g=";
+  };
+
+  npmDepsHash = "sha256-0Prl8WwuP6sntxc2luN96Bpfmgk9RYodNMcpCtzCqr0=";
+
+  npmBuildScript = npmBuildScript;
+
+  # https://github.com/cyyynthia/vite-plugin-magical-svg/pull/35
+  preBuild = ''
+    substituteInPlace node_modules/vite-plugin-magical-svg/dist/index.js \
+      --replace-fail \
+        'await transformRefs(asset.xml.svg, async (ref, isFile) => {' \
+        'if (asset.xml.svg["#sprite"]) asset.xml.svg.$$.sort((a, b) => a.$.id.localeCompare(b.$.id)); await transformRefs(asset.xml.svg, async (ref, isFile) => {'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    cp -r dist $out
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Web admin UI for Garage";
+    changelog = "https://git.deuxfleurs.fr/Deuxfleurs/garage-webadmin/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://git.deuxfleurs.fr/Deuxfleurs/garage-webadmin";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      herbetom
+      anish
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/ga/garage_2/package.nix b/pkgs/by-name/ga/garage_2/package.nix
index 93b26ac0b11e..b0bda8147cb7 100644
--- a/pkgs/by-name/ga/garage_2/package.nix
+++ b/pkgs/by-name/ga/garage_2/package.nix
@@ -12,6 +12,8 @@
   nix-update-script,
   nixosTests,
   stdenv,
+  garage-webadmin,
+  withWebAdmin ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "garage";
@@ -49,6 +51,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     SODIUM_USE_PKG_CONFIG = true;
     LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
     ZSTD_SYS_USE_PKG_CONFIG = true;
+  }
+  // lib.optionalAttrs withWebAdmin {
+    GARAGE_WEBADMIN_DIST = garage-webadmin.override {
+      npmBuildScript = "build:integrated";
+    };
   };
 
   # See https://git.deuxfleurs.fr/Deuxfleurs/garage/src/tag/v2.4.1/nix/compile.nix#L71-L78
@@ -66,7 +73,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "sqlite"
     "syslog"
     "telemetry-otlp"
-  ];
+  ]
+  ++ lib.optional withWebAdmin "webadmin";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd garage \
