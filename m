From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] prettier-plugin-xml: init at 3.4.2
Date: Sun, 14 Sep 2025 16:36:29 +0000
Message-ID: <442943.patch.bb2bd1deae70@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943/commits/bb2bd1deae70da89c677bda10b34ac9a9e629138
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/plugins/default.nix  | 12 ++++
 .../plugins/prettier/plugin-xml/default.nix   | 72 +++++++++++++++++++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier/plugins/prettier/plugin-xml/default.nix

diff --git a/pkgs/by-name/pr/prettier/plugins/default.nix b/pkgs/by-name/pr/prettier/plugins/default.nix
index bf1d8ae1986a..b4662ed06678 100644
--- a/pkgs/by-name/pr/prettier/plugins/default.nix
+++ b/pkgs/by-name/pr/prettier/plugins/default.nix
@@ -45,4 +45,16 @@
       yarnInstallHook
       ;
   };
+
+  prettier-plugin-xml = import ./prettier/plugin-xml {
+    inherit
+      fetchFromGitHub
+      fetchYarnDeps
+      nodejs
+      stdenv
+      yarnBuildHook
+      yarnConfigHook
+      yarnInstallHook
+      ;
+  };
 }
diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-xml/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-xml/default.nix
new file mode 100644
index 000000000000..f1b54d8ae997
--- /dev/null
+++ b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-xml/default.nix
@@ -0,0 +1,72 @@
+/**
+  ## Notes
+
+  Git Tag 3.4.2 was unpublished, nuking changes that made it compatible with
+  NodeJS, so `rev` is currently used, check following links for details;
+
+  - https://github.com/prettier/plugin-xml/blob/main/CHANGELOG.md
+  - https://github.com/prettier/plugin-xml/commit/e8481dceaf50a4c4c6be853c4cd80d4b604d1465
+
+  The `package.json` defines a "script.prepare" that Yarn implicitly executes
+  which also requires husky for development, this is disabled explicitly in
+  `buildPhase` here as it is unnecessary.
+*/
+{
+  fetchFromGitHub,
+  fetchYarnDeps,
+  nodejs,
+  stdenv,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+  ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prettier-plugin-xml";
+  packageName = "@prettier/plugin-xml";
+  version = "3.4.2";
+
+  src = fetchFromGitHub {
+    owner = "prettier";
+    repo = "plugin-xml";
+    # tag = "v${finalAttrs.version}";
+    rev = "cc686f6c8b9dab4ffef8c5da41a7fe8faba013e3";
+    hash = "sha256-N65TxaOa/uGGQutGcVDttUBc/bA1tF0UNuiY/kOkK1o=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-jryulyIx+pMVVOLkeDcWVMJGIT67kIQEnHAloPImQRU=";
+  };
+
+  yarnKeepDevDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --ignore-scripts --offline install
+    node ./bin/languages.js
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir $out
+
+    cp -r ./package.json ./bin ./src ./node_modules $out/
+  '';
+
+  nativeBuildInputs = [
+    nodejs
+    yarnBuildHook
+    yarnConfigHook
+    yarnInstallHook
+  ];
+
+  meta = {
+    description = "Prettier XML Plugin";
+    homepage = "https://github.com/prettier/prettier-xml#readme";
+    license = "MIT";
+  };
+})
