From: "Fabrice Marguerie" <2544998+metafab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] otel-gui: init at 3.0.0
Date: Tue, 20 Oct 2026 23:38:19 +0000
Message-ID: <576596.patch.babfcfd4f932@nixpkgs.nixlore.dev>
In-Reply-To: <576596@nixpkgs.nixlore.dev>
References: <576596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576596/commits/babfcfd4f93234710d95368d29adee97a0a04e47
X-GitHub-Login: metafab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>

Assisted-by: GitHub Copilot (gpt-6-luna)
---
 pkgs/by-name/ot/otel-gui/package.nix | 78 ++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/ot/otel-gui/package.nix

diff --git a/pkgs/by-name/ot/otel-gui/package.nix b/pkgs/by-name/ot/otel-gui/package.nix
new file mode 100644
index 000000000000..1c0d40248e1b
--- /dev/null
+++ b/pkgs/by-name/ot/otel-gui/package.nix
@@ -0,0 +1,78 @@
+{
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  lib,
+  makeWrapper,
+  nodejs_22,
+  pnpmConfigHook,
+  pnpm_11,
+  stdenvNoCC,
+}:
+let
+  pnpm = pnpm_11;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "otel-gui";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "metafab";
+    repo = "otel-gui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EClh/Vr5myf4SsyXl70bl11rwZXyRRQKUw2XC1ECXE4=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs_22
+    pnpm
+    pnpmConfigHook
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname src version;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-rwH9sgRhUJiiHPBFEElRTwB6PkFKMy0sez5baAm1BpE=";
+  };
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail '"packageManager": "pnpm@11.13.0"' \
+        '"packageManager": "pnpm@11.27.0"'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm run build
+    pnpm run sea:bundle
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    CI=true pnpm install --prod --offline --frozen-lockfile --ignore-scripts
+
+    appDir="$out/lib/otel-gui"
+    mkdir -p "$appDir" "$out/bin"
+    cp -r build node_modules package.json packages proto "$appDir/"
+    cp dist/sea-launcher.cjs "$appDir/otel-gui.cjs"
+
+    makeWrapper ${nodejs_22}/bin/node "$out/bin/otel-gui" \
+      --add-flags "$appDir/otel-gui.cjs"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Lightweight OpenTelemetry viewer for traces, logs, and metrics";
+    homepage = "https://github.com/metafab/otel-gui";
+    license = lib.licenses.mit;
+    mainProgram = "otel-gui";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
