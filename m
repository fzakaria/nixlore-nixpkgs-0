From: "chansuke" <moonset20@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] difit: init at 3.1.10
Date: Mon, 19 Jan 2026 17:01:40 +0000
Message-ID: <481694.patch.26fd89fe9afa@nixpkgs.nixlore.dev>
In-Reply-To: <481694@nixpkgs.nixlore.dev>
References: <481694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481694/commits/26fd89fe9afae6d7b669b4edc5f1788605e2028a
X-GitHub-Login: chansuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/difit/package.nix | 91 +++++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/di/difit/package.nix

diff --git a/pkgs/by-name/di/difit/package.nix b/pkgs/by-name/di/difit/package.nix
new file mode 100644
index 000000000000..e1eca1c58e4a
--- /dev/null
+++ b/pkgs/by-name/di/difit/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
+  jq,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  makeWrapper,
+  nix-update-script,
+  versionCheckHook,
+  git,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "difit";
+  version = "3.1.10";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "yoshiko-pg";
+    repo = "difit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Yr7x8NJJP3X8YP5tGNMmn4mUxrmz3RMvnx9MPz4jj7o=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-IRCr/Fo0lgv+JSMIYrTpyWgGA6EORCNL+igK88dkJNg=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm_10
+    jq
+    makeWrapper
+  ];
+
+  postPatch = ''
+    jq 'del(.scripts.prepare)' package.json > package.json.tmp
+    mv package.json.tmp package.json
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm build
+    pnpm prune --prod
+    find node_modules -xtype l -delete
+    rm -f node_modules/.modules.yaml
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    appdir="$out/lib/difit"
+    mkdir -p "$appdir" "$out/bin"
+
+    cp -r dist node_modules package.json "$appdir"/
+
+    makeWrapper ${nodejs}/bin/node "$out/bin/difit" \
+      --add-flags "$appdir/dist/cli/index.js" \
+      --set NODE_PATH "$appdir/node_modules" \
+      --prefix PATH : ${lib.makeBinPath [ git ]}
+
+    install -Dm644 SKILL.md "$out/share/difit/SKILL.md"
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight CLI tool for viewing and reviewing Git commit diffs in a GitHub-like interface";
+    homepage = "https://github.com/yoshiko-pg/difit";
+    changelog = "https://github.com/yoshiko-pg/difit/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "difit";
+    maintainers = with lib.maintainers; [ chansuke ];
+    platforms = nodejs.meta.platforms;
+  };
+})
