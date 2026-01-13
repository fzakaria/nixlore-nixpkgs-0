From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e-invoice-eu: init at 2.2.0
Date: Tue, 13 Jan 2026 12:20:58 +0000
Message-ID: <479659.patch.3f4812c6f057@nixpkgs.nixlore.dev>
In-Reply-To: <479659@nixpkgs.nixlore.dev>
References: <479659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479659/commits/3f4812c6f057bcf820ec42b90112c831b2c49439
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e-/e-invoice-eu/package.nix | 82 ++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/e-/e-invoice-eu/package.nix

diff --git a/pkgs/by-name/e-/e-invoice-eu/package.nix b/pkgs/by-name/e-/e-invoice-eu/package.nix
new file mode 100644
index 000000000000..7314ee35d976
--- /dev/null
+++ b/pkgs/by-name/e-/e-invoice-eu/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  makeBinaryWrapper,
+  nix-update-script,
+  nodejs,
+  pnpm,
+  pnpmConfigHook,
+  versionCheckHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "e-invoice-eu";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "gflohr";
+    repo = "e-invoice-eu";
+    tag = "v${finalAttrs.version}";
+    hash = "";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "";
+    fetcherVersion = 3;
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    nodejs
+    pnpmConfigHook
+    pnpm
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --filter "@e-invoice-eu/cli" build
+
+    runHook postBuild
+  '';
+
+  env.CI = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/node_modules/cli
+    mkdir $out/bin
+
+    # Re-install only production dependencies
+    rm -rf node_modules packages/*/node_modules apps/*/node_modules
+    pnpm config set nodeLinker hoisted
+    pnpm config set preferSymlinkedExecutables false
+    pnpm --filter @e-invoice-eu/cli install --offline --prod --ignore-scripts
+
+    cp -r apps/cli/dist $out/lib/node_modules/cli/
+    cp -rL node_modules $out/lib/node_modules/cli/
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/e-invoice-eu \
+      --add-flags $out/lib/node_modules/cli/dist/index.js
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Generate e-invoices conforming to EN16931 (Factur-X/ZUGFeRD, UBL, CII, XRechnung aka X-Rechnung) from LibreOffice Calc/Excel data or JSON";
+    mainProgram = "e-invoice-eu";
+    homepage = "https://github.com/gflohr/e-invoice-eu";
+    changelog = "https://github.com/gflohr/e-invoice-eu/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ derdennisop ];
+    inherit (nodejs.meta) platforms;
+  };
+})
