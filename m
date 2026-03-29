From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mgrep: migrate fetchPnpmDeps from fetcherVersion = 2 to fetcherVersion = 3
Date: Sun, 29 Mar 2026 12:09:13 +0000
Message-ID: <504671.patch.70ac4b6350f4@nixpkgs.nixlore.dev>
In-Reply-To: <504671@nixpkgs.nixlore.dev>
References: <504671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504671/commits/70ac4b6350f449aa9c515fa3836d49bf52ccdc79
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-i2p/package.nix     | 28 ++++++++++++
 pkgs/by-name/mg/mgrep/package.nix      |  4 +-
 pkgs/by-name/ya/yamlresume/package.nix | 63 ++++++++++++++++++++++++++
 3 files changed, 93 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/go/go-i2p/package.nix
 create mode 100644 pkgs/by-name/ya/yamlresume/package.nix

diff --git a/pkgs/by-name/go/go-i2p/package.nix b/pkgs/by-name/go/go-i2p/package.nix
new file mode 100644
index 000000000000..96160315e87c
--- /dev/null
+++ b/pkgs/by-name/go/go-i2p/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-i2p";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "go-i2p";
+    repo = "go-i2p";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Qu6fbVfe/ve0rCPgpc5gLev7qqLUYjuPCtOcsFbnAyA=";
+  };
+
+  vendorHash = null;
+
+  meta = {
+    description = "Go implementation of the I2P Router protocol";
+    homepage = "https://go-i2p.github.io/go-i2p/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ VZstless ];
+    mainProgram = "go-i2p";
+  };
+})
diff --git a/pkgs/by-name/mg/mgrep/package.nix b/pkgs/by-name/mg/mgrep/package.nix
index 30f103e33700..6d6673521f7f 100644
--- a/pkgs/by-name/mg/mgrep/package.nix
+++ b/pkgs/by-name/mg/mgrep/package.nix
@@ -23,8 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    fetcherVersion = 2;
-    hash = "sha256-qNsYMp25OAbbv+K7qvNRB+7QzzrgtrKQkUoe9IMIR5c=";
+    fetcherVersion = 3;
+    hash = "sha256-T1mbRDBLU4SjZSgqyKgusZe5UV9hI+/bAmBYoAWcWtQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ya/yamlresume/package.nix b/pkgs/by-name/ya/yamlresume/package.nix
new file mode 100644
index 000000000000..116921dbe9e0
--- /dev/null
+++ b/pkgs/by-name/ya/yamlresume/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yamlresume";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "yamlresume";
+    repo = "yamlresume";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fMbXo2iv58nOoQdqbJRRuOH6XCfrNUvHmSULGffxDFQ=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 3;
+    hash = "sha256-2ACPsh7ly9m8endYRoYgn9lntAo4NDeMdxPNkYhT7a4=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm build:prod
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    pnpm test
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/lib/yamlresume
+    cp -R packages $out/lib/yamlresume
+    ln -s $out/lib/yamlresume/cli/dist/cli.js $out/bin/yamlresume
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manage and version control resumes using YAML";
+    homepage = "https://yamlresume.dev/";
+    changelog = "https://github.com/yamlresume/yamlresume/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ VZstless ];
+    mainProgram = "yamlresume";
+  };
+})
