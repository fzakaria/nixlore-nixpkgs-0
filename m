From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] prettier-plugin-pug: init at 3.4.2
Date: Sun, 14 Sep 2025 16:36:27 +0000
Message-ID: <442943.patch.c91c3328912a@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943/commits/c91c3328912a43e7b9de04b17c45a13f67d2e725
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/plugins/default.nix  | 10 +++
 .../plugins/prettier/plugin-pug/default.nix   | 69 +++++++++++++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix

diff --git a/pkgs/by-name/pr/prettier/plugins/default.nix b/pkgs/by-name/pr/prettier/plugins/default.nix
index 382f050f67fe..33d1f696e056 100644
--- a/pkgs/by-name/pr/prettier/plugins/default.nix
+++ b/pkgs/by-name/pr/prettier/plugins/default.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   fetchYarnDeps,
   nodejs,
+  pnpm_9,
   stdenv,
   yarnBuildHook,
   yarnConfigHook,
@@ -20,4 +21,13 @@
       yarnInstallHook
       ;
   };
+
+  prettier-plugin-pug = import ./prettier/plugin-pug {
+    inherit
+      fetchFromGitHub
+      nodejs
+      stdenv
+      pnpm_9
+      ;
+  };
 }
diff --git a/pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix
new file mode 100644
index 000000000000..8ed952e40def
--- /dev/null
+++ b/pkgs/by-name/pr/prettier/plugins/prettier/plugin-pug/default.nix
@@ -0,0 +1,69 @@
+/**
+  ## Attributions
+
+  - https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm
+  - https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion
+*/
+{
+  fetchFromGitHub,
+  nodejs,
+  pnpm_9,
+  stdenv,
+  ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prettier-plugin-pug";
+  packageName = "@prettier/plugin-pug";
+  version = "3.4.2";
+
+  src = fetchFromGitHub {
+    owner = "prettier";
+    repo = "plugin-pug";
+    tag = finalAttrs.version;
+    hash = "sha256-4CsKMj8Xnq+dlGzLAG2hV8jTCMYBYhaV/uoKAfztSGs=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_9.configHook
+    pnpm_9
+  ];
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+    pnpm = pnpm_9;
+    fetcherVersion = 2;
+    hash = "sha256-4IS2dvcODzeakx8ezIQkoz6PLEP8Sm4OFz0EWQ0jXoA=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build:code
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r ./node_modules ./dist ./package.json $out/
+
+    runHook postInstall
+  '';
+
+  doCheck = false;
+  doInstallCheck = false;
+
+  meta = {
+    description = "Prettier Pug Plugin";
+    homepage = "https://github.com/prettier/plugin-pug";
+    license = "MIT";
+  };
+})
