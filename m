From: "clay53" <clayton@claytondoesthings.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mongodb-mcp-server: init at 1.14.0
Date: Fri, 24 Jul 2026 18:38:28 +0000
Message-ID: <545338.patch.7f09081b0036@nixpkgs.nixlore.dev>
In-Reply-To: <545338@nixpkgs.nixlore.dev>
References: <545338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545338/commits/7f09081b003656ab01ef23a923b66effcb0c6b87
X-GitHub-Login: clay53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Model Context Protocol server to connect to MongoDB databases and
MongoDB Atlas clusters.

https://github.com/mongodb-js/mongodb-mcp-server

Assisted-by: Claude Code (Claude Opus 4.8, claude-opus-4-8)
---
 .../by-name/mo/mongodb-mcp-server/package.nix | 90 +++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/mo/mongodb-mcp-server/package.nix

diff --git a/pkgs/by-name/mo/mongodb-mcp-server/package.nix b/pkgs/by-name/mo/mongodb-mcp-server/package.nix
new file mode 100644
index 000000000000..0d544e4968d9
--- /dev/null
+++ b/pkgs/by-name/mo/mongodb-mcp-server/package.nix
@@ -0,0 +1,90 @@
+{
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  lib,
+  makeWrapper,
+  nix-update-script,
+  nodejs_24,
+  pnpm_11,
+  pnpmConfigHook,
+  stdenv,
+  versionCheckHook,
+}:
+let
+  nodejs = nodejs_24;
+  pnpm = pnpm_11;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mongodb-mcp-server";
+  version = "1.14.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mongodb-js";
+    repo = "mongodb-mcp-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n/KY3Od+IgqIY1/RgZNf7T2vWTZxnQZbT1N80Qu3BiQ=";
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
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-svT6N2+fe3yDFPzV9ih1Iz6vdgXQSIb06dLZj2FKOH4=";
+  };
+
+  dontStrip = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # The prepare script (husky && pnpm run build) doesn't do anything useful in this context
+    # since husky just installs git hooks, the package is already built, and it causes an error
+    pnpm pkg delete scripts.prepare
+
+    # --config.inject-workspace-packages=true: enables workspace option required by deploy since pnpm 10
+    pnpm --filter ${finalAttrs.pname} \
+         --offline \
+         --prod \
+         --config.inject-workspace-packages=true \
+         deploy $out/lib/mongodb-mcp-server
+
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe nodejs} $out/bin/mongodb-mcp-server \
+      --add-flags "$out/lib/mongodb-mcp-server/dist/esm/index.js"
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Model Context Protocol server to connect to MongoDB databases and MongoDB Atlas clusters";
+    homepage = "https://github.com/mongodb-js/mongodb-mcp-server";
+    changelog = "https://github.com/mongodb-js/mongodb-mcp-server/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ clay53 ];
+    mainProgram = "mongodb-mcp-server";
+    platforms = nodejs.meta.platforms;
+  };
+})
