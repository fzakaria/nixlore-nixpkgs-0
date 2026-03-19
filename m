From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctx7: init at 0.3.9
Date: Thu, 19 Mar 2026 15:52:25 +0000
Message-ID: <501343.patch.c8e2dee28379@nixpkgs.nixlore.dev>
In-Reply-To: <501343@nixpkgs.nixlore.dev>
References: <501343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501343/commits/c8e2dee28379778d275a8cc9684c0faeceb790ba
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctx7/package.nix | 81 ++++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/ct/ctx7/package.nix

diff --git a/pkgs/by-name/ct/ctx7/package.nix b/pkgs/by-name/ct/ctx7/package.nix
new file mode 100644
index 000000000000..9df02ddda524
--- /dev/null
+++ b/pkgs/by-name/ct/ctx7/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  versionCheckHook,
+
+  nodejs,
+  pnpm,
+  pnpmConfigHook,
+  fetchPnpmDeps,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ctx7";
+  version = "0.3.9";
+
+  src = fetchFromGitHub {
+    owner = "upstash";
+    repo = "context7";
+    tag = "${finalAttrs.pname}@${finalAttrs.version}";
+    hash = "sha256-nrJCYezH9VDd1Ptpg5xATx0ByweTw8dkKT2y3rnFHd8=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm
+    pnpmConfigHook
+    makeWrapper
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 3;
+    hash = "sha256-8RRHfCTZVC91T1Qx+ACCo2oG4ZwMNy5WYakCjmBhe3Q=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --filter ${finalAttrs.pname} build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    pnpm \
+      --filter ${finalAttrs.pname} \
+      --offline \
+      --config.inject-workspace-packages=true \
+      --config.shamefully-hoist=true \
+      deploy $out/lib/ctx7
+
+    mkdir -p $out/bin
+    makeWrapper ${nodejs}/bin/node $out/bin/ctx7 \
+      --add-flags "$out/lib/ctx7/dist/index.js"
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "${finalAttrs.pname}@(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Context7 CLI - Manage AI coding skills and documentation context";
+    homepage = "https://context7.com/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arunoruto ];
+    mainProgram = "ctx7";
+    platforms = lib.platforms.unix;
+  };
+})
