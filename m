From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotagents: init at 3.3.0
Date: Sat, 17 Oct 2026 01:49:29 +0000
Message-ID: <575079.patch.df316fd27730@nixpkgs.nixlore.dev>
In-Reply-To: <575079@nixpkgs.nixlore.dev>
References: <575079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575079/commits/df316fd27730fcd3103055e719be247e5bf2cadf
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package manager for .agents directories by Sentry. Declares agent skill
dependencies in agents.toml, locks them, and shares them across a team.

Built from the pnpm workspace source, keeping only the CLI and its
library with production dependencies. git is added to PATH since skill
sources are fetched through it.

https://github.com/getsentry/dotagents
---
 pkgs/by-name/do/dotagents/package.nix | 101 ++++++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/do/dotagents/package.nix

diff --git a/pkgs/by-name/do/dotagents/package.nix b/pkgs/by-name/do/dotagents/package.nix
new file mode 100644
index 000000000000..28b4b0b727b0
--- /dev/null
+++ b/pkgs/by-name/do/dotagents/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpm_10,
+  pnpmConfigHook,
+  nodejs-slim,
+  makeBinaryWrapper,
+  git,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dotagents";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "getsentry";
+    repo = "dotagents";
+    tag = finalAttrs.version;
+    hash = "sha256-EnVCH0tKCUEcKu+CvkOgc3y9QM0k3rPeJbJ6qcfXVhI=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pnpmWorkspaces = [ "@sentry/dotagents..." ];
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    pnpm = pnpm_10;
+    fetcherVersion = 4;
+    hash = "sha256-eDumJk2N7z5tvfvAkOWFUr1zZhaBQbA+yGtBf3OEKXg=";
+  };
+
+  nativeBuildInputs = [
+    nodejs-slim
+    pnpmConfigHook
+    pnpm_10
+    makeBinaryWrapper
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --filter "@sentry/dotagents..." build
+
+    runHook postBuild
+  '';
+
+  preInstall = ''
+    rm -rf node_modules packages/*/node_modules
+    pnpm install \
+      --offline \
+      --ignore-scripts \
+      --filter="@sentry/dotagents..." \
+      --frozen-lockfile \
+      --prod
+    find packages/*/dist -type f \( -name "*.d.ts" -o -name "*.map" \) -delete
+    find node_modules packages/*/node_modules -xtype l -delete
+    rm node_modules/.modules.yaml
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib/dotagents/packages}
+    cp -r node_modules $out/lib/dotagents/
+    for pkg in dotagents dotagents-lib; do
+      mkdir -p $out/lib/dotagents/packages/$pkg
+      cp -r packages/$pkg/{package.json,dist,node_modules} $out/lib/dotagents/packages/$pkg/
+    done
+
+    makeWrapper ${lib.getExe nodejs-slim} $out/bin/dotagents \
+      --prefix PATH : ${lib.makeBinPath [ git ]} \
+      --add-flags $out/lib/dotagents/packages/dotagents/dist/cli/index.js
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
+    description = "Package manager for .agents directories";
+    homepage = "https://github.com/getsentry/dotagents";
+    changelog = "https://github.com/getsentry/dotagents/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ otavio ];
+    mainProgram = "dotagents";
+    platforms = nodejs-slim.meta.platforms;
+  };
+})
