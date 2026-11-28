From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-language-server: migrate to by-name
Date: Sat, 28 Nov 2026 14:32:42 +0000
Message-ID: <594588.patch.4061a3bafc6b@nixpkgs.nixlore.dev>
In-Reply-To: <594588@nixpkgs.nixlore.dev>
References: <594588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594588/commits/4061a3bafc6b54c4b2f7f0800a02535480b0d297
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/ansible-language-server/package.nix    | 76 +++++++++++++++++++
 .../ansible-language-server/default.nix       | 76 -------------------
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 76 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/an/ansible-language-server/package.nix
 delete mode 100644 pkgs/development/tools/language-servers/ansible-language-server/default.nix

diff --git a/pkgs/by-name/an/ansible-language-server/package.nix b/pkgs/by-name/an/ansible-language-server/package.nix
new file mode 100644
index 000000000000..f22703fcc2b1
--- /dev/null
+++ b/pkgs/by-name/an/ansible-language-server/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  makeWrapper,
+  nodejs,
+  pnpm_11,
+  pnpmConfigHook,
+  python3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ansible-language-server";
+  version = finalAttrs.vscodeAnsibleVersion; # Language server version from the repo at packages/ansible-language-server/package.json is stuck at 0.0.0
+  vscodeAnsibleVersion = "26.11.0"; # vscode-ansible version
+
+  src = fetchFromGitHub {
+    owner = "ansible";
+    repo = "vscode-ansible";
+    tag = "v${finalAttrs.vscodeAnsibleVersion}";
+    hash = "sha256-p+0GHLQDMnSLKq8fvI7RM+P2V8EHnyyyS16ypFbjwqo=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    pnpmConfigHook
+    pnpm_11
+  ];
+
+  pnpmWorkspaces = [ "@ansible/ansible-language-server" ];
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pnpmWorkspaces
+      pname
+      version
+      src
+      ;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-SSRcA4GQ8yAQ7l5hoB52RuuFjSMrmKCKpDM/QksoZUo=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm --filter=@ansible/ansible-language-server run build:dist
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/node_modules/ansible-language-server
+    mkdir -p $out/bin
+
+    mv packages/ansible-language-server/dist/* $out/lib/node_modules/ansible-language-server/
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/ansible-language-server \
+      --prefix PATH : ${python3}/bin \
+      --add-flags "$out/lib/node_modules/ansible-language-server/server.cjs" \
+      --set NODE_PATH "$out/lib/node_modules/"
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/ansible/vscode-ansible/releases/tag/v${finalAttrs.vscodeAnsibleVersion}";
+    description = "Ansible Language Server";
+    mainProgram = "ansible-language-server";
+    homepage = "https://github.com/ansible/vscode-ansible";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      dtvillafana
+      robsliwi
+    ];
+  };
+})
diff --git a/pkgs/development/tools/language-servers/ansible-language-server/default.nix b/pkgs/development/tools/language-servers/ansible-language-server/default.nix
deleted file mode 100644
index f22703fcc2b1..000000000000
--- a/pkgs/development/tools/language-servers/ansible-language-server/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchPnpmDeps,
-  makeWrapper,
-  nodejs,
-  pnpm_11,
-  pnpmConfigHook,
-  python3,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ansible-language-server";
-  version = finalAttrs.vscodeAnsibleVersion; # Language server version from the repo at packages/ansible-language-server/package.json is stuck at 0.0.0
-  vscodeAnsibleVersion = "26.11.0"; # vscode-ansible version
-
-  src = fetchFromGitHub {
-    owner = "ansible";
-    repo = "vscode-ansible";
-    tag = "v${finalAttrs.vscodeAnsibleVersion}";
-    hash = "sha256-p+0GHLQDMnSLKq8fvI7RM+P2V8EHnyyyS16ypFbjwqo=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    nodejs
-    pnpmConfigHook
-    pnpm_11
-  ];
-
-  pnpmWorkspaces = [ "@ansible/ansible-language-server" ];
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs)
-      pnpmWorkspaces
-      pname
-      version
-      src
-      ;
-    pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = "sha256-SSRcA4GQ8yAQ7l5hoB52RuuFjSMrmKCKpDM/QksoZUo=";
-  };
-
-  buildPhase = ''
-    runHook preBuild
-    pnpm --filter=@ansible/ansible-language-server run build:dist
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/node_modules/ansible-language-server
-    mkdir -p $out/bin
-
-    mv packages/ansible-language-server/dist/* $out/lib/node_modules/ansible-language-server/
-
-    makeWrapper ${lib.getExe nodejs} $out/bin/ansible-language-server \
-      --prefix PATH : ${python3}/bin \
-      --add-flags "$out/lib/node_modules/ansible-language-server/server.cjs" \
-      --set NODE_PATH "$out/lib/node_modules/"
-    runHook postInstall
-  '';
-
-  meta = {
-    changelog = "https://github.com/ansible/vscode-ansible/releases/tag/v${finalAttrs.vscodeAnsibleVersion}";
-    description = "Ansible Language Server";
-    mainProgram = "ansible-language-server";
-    homepage = "https://github.com/ansible/vscode-ansible";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      dtvillafana
-      robsliwi
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 298ddfefe2e6..615ca92cf9df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4320,10 +4320,6 @@ with pkgs;
 
   ansible = python3Packages.toPythonApplication python3Packages.ansible-core;
 
-  ansible-language-server =
-    callPackage ../development/tools/language-servers/ansible-language-server
-      { };
-
   ansible-builder = with python3Packages; toPythonApplication ansible-builder;
 
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
