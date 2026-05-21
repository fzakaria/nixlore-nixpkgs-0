From: "Daniel Minks" <danielminks1230@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] prettier-java: init at 2.9.2
Date: Thu, 21 May 2026 22:37:35 +0000
Message-ID: <522821.patch.e90978424d56@nixpkgs.nixlore.dev>
In-Reply-To: <522821@nixpkgs.nixlore.dev>
References: <522821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522821/commits/e90978424d56dc1a0cd9dbc6de11d2816ac4bfe6
X-GitHub-Login: minksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prettier-java is a prettier plugin for java code. This package provides a binary with prettier-java pre-added to be used as a standalone code formatter.
---
 pkgs/by-name/pr/prettier-java/package.nix | 65 +++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier-java/package.nix

diff --git a/pkgs/by-name/pr/prettier-java/package.nix b/pkgs/by-name/pr/prettier-java/package.nix
new file mode 100644
index 000000000000..20d3d997a5bd
--- /dev/null
+++ b/pkgs/by-name/pr/prettier-java/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  fetchYarnDeps,
+  makeBinaryWrapper,
+  nodejs,
+  prettier,
+}: stdenv.mkDerivation
+  (finalAttrs: {
+    pname = "prettier-java";
+    version = "2.9.2";
+
+    src = fetchFromGitHub {
+      owner = "jhipster";
+      repo = "prettier-java";
+      tag = "prettier-plugin-java@${finalAttrs.version}";
+      hash = "sha256-Sdd7nE1mgz05W6FF8BSTPbuhcJCnV/rGzrySJSLAT7w=";
+    };
+
+    yarnOfflineCache = fetchYarnDeps {
+      yarnLock = finalAttrs.src + "/yarn.lock";
+      hash = "sha256-Y3QCh9Dv17eROlZB7Fd8z0io7cbgHasBbK+IgrCCWkY=";
+    };
+
+    nativeBuildInputs = [
+      yarnConfigHook
+      yarnBuildHook
+      yarnInstallHook
+      # Needed for executing package.json scripts
+      nodejs
+    ];
+
+    buildInputs = [
+      makeBinaryWrapper
+    ];
+
+    installPhase = ''
+      runHook yarnInstall
+
+      #Dependancies
+      mkdir -p $out/lib
+      cp -r ./node_modules $out/lib
+
+      #Out File
+      cp -r dist $out/
+
+      makeBinaryWrapper "${lib.getExe prettier}" "$out/bin/prettier-java" \
+        --set NODE_PATH "$out/lib/node_modules" \
+        --add-flags "--plugin" \
+        --add-flags "$out/dist/index.cjs"
+    '';
+    
+    meta = {
+      description = "Prettier with prettier-java preloaded";
+      license = lib.licensesSpdx."Apache-2.0";
+      mainProgram = "prettier-java";
+      maintainers = [
+        lib.maintainers.minksd
+      ];
+    };
+  })
