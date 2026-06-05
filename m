From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mo-viewer: init at 1.6.1
Date: Fri, 05 Jun 2026 13:32:03 +0000
Message-ID: <528423.patch.3eca8b94641e@nixpkgs.nixlore.dev>
In-Reply-To: <528423@nixpkgs.nixlore.dev>
References: <528423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528423/commits/3eca8b94641e9dc0ab4c3da6d57fc9fc64edc770
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 4.8 <noreply@anthropic.com>
---
 pkgs/by-name/mo/mo-viewer/package.nix | 103 ++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/mo/mo-viewer/package.nix

diff --git a/pkgs/by-name/mo/mo-viewer/package.nix b/pkgs/by-name/mo/mo-viewer/package.nix
new file mode 100644
index 000000000000..6538afbfad93
--- /dev/null
+++ b/pkgs/by-name/mo/mo-viewer/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenvNoCC,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm_10,
+  jq,
+  pnpmConfigHook,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mo-viewer";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "k1LoW";
+    repo = "mo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/PiMYllj0l3XwIkqT/sc7U/vGXdNmTD8RowZWe9ZDR8=";
+  };
+
+  frontend = stdenvNoCC.mkDerivation (finalFrontendAttrs: {
+    pname = "${finalAttrs.pname}-frontend";
+    inherit (finalAttrs) version src;
+
+    pnpmRoot = "internal/frontend";
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalFrontendAttrs) pname version src;
+      sourceRoot = "${finalFrontendAttrs.src.name}/internal/frontend";
+      pnpm = pnpm_10;
+      fetcherVersion = 4;
+      hash = "sha256-thlwYvB7y6RFwLknbQt5evF4xQVzllrQqVYDdKSbEUM=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      pnpm_10
+      pnpmConfigHook
+      jq
+    ];
+
+    postPatch = ''
+      jq 'del(.pnpm.executionEnv)' internal/frontend/package.json > internal/frontend/package.json.tmp
+      mv internal/frontend/package.json.tmp internal/frontend/package.json
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm -C internal/frontend run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r internal/static/dist $out
+      runHook postInstall
+    '';
+  });
+
+  vendorHash = "sha256-rmtJswO3DWWxpb2uk91aIatc7ugNmsqzwlEeKdX7ITE=";
+
+  preBuild = ''
+    cp -r ${finalAttrs.frontend} internal/static/dist
+  '';
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/k1LoW/mo/version.Revision=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd 'mo' \
+      --bash <("$out/bin/mo" completion bash) \
+      --zsh <("$out/bin/mo" completion zsh) \
+      --fish <("$out/bin/mo" completion fish)
+  '';
+
+  doCheck = !stdenvNoCC.hostPlatform.isDarwin;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/k1LoW/mo";
+    description = "Markdown viewer that opens .md files in a browser";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryota2357 ];
+    mainProgram = "mo";
+  };
+})
