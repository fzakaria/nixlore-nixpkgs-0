From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secretlint: init at 11.0.2
Date: Sat, 16 Aug 2025 18:02:28 +0000
Message-ID: <434279.patch.5d436b744c67@nixpkgs.nixlore.dev>
In-Reply-To: <434279@nixpkgs.nixlore.dev>
References: <434279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434279/commits/5d436b744c678ee10dcd17dbd3ea328dffd889b1
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secretlint/package.nix | 70 ++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/se/secretlint/package.nix

diff --git a/pkgs/by-name/se/secretlint/package.nix b/pkgs/by-name/se/secretlint/package.nix
new file mode 100644
index 000000000000..4dee02fbac2c
--- /dev/null
+++ b/pkgs/by-name/se/secretlint/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  makeWrapper,
+  nodejs,
+  pnpm_10,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "secretlint";
+  version = "11.0.2";
+
+  src = fetchFromGitHub {
+    owner = "secretlint";
+    repo = "secretlint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LJ1zYv0w7e9fPLfhzfCdasloRUdcy8lfMIQTyHqAY/Y=";
+  };
+
+  pnpmDeps = pnpm_10.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 2;
+    hash = "sha256-jEmpyj83ORKUWHzVYoFzKdaB7epLam33nP7t0z5QmlE=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    pnpm_10.configHook
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm run build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/lib
+    cp -r node_modules $out/lib/
+    cp -r packages $out/lib/
+    cp -r examples $out/lib/
+    makeWrapper ${lib.getExe nodejs} $out/bin/secretlint \
+      --inherit-argv0 \
+      --prefix NODE_PATH : "$out/lib/node_modules" \
+      --add-flags $out/lib/packages/secretlint/bin/secretlint.js
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pluggable linting tool to prevent committing credentials";
+    homepage = "https://github.com/secretlint/secretlint";
+    changelog = "https://github.com/secretlint/secretlint/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+    mainProgram = "secretlint";
+  };
+})
