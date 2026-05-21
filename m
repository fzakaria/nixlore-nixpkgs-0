From: "Daniel Minks" <danielminks1230@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prettier-java: refactor: nix fmt
Date: Thu, 21 May 2026 22:37:38 +0000
Message-ID: <522821.patch.e1d5f76f905b@nixpkgs.nixlore.dev>
In-Reply-To: <522821@nixpkgs.nixlore.dev>
References: <522821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522821/commits/e1d5f76f905bc7313414b5c3b51ddc3e1ce232ff
X-GitHub-Login: minksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier-java/package.nix | 98 +++++++++++------------
 1 file changed, 49 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/pr/prettier-java/package.nix b/pkgs/by-name/pr/prettier-java/package.nix
index 472a6f35b671..ae67d62bca45 100644
--- a/pkgs/by-name/pr/prettier-java/package.nix
+++ b/pkgs/by-name/pr/prettier-java/package.nix
@@ -9,61 +9,61 @@
   makeBinaryWrapper,
   nodejs,
   prettier,
-}: stdenv.mkDerivation
-  (finalAttrs: {
-    pname = "prettier-java";
-    version = "2.9.2";
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prettier-java";
+  version = "2.9.2";
 
-    src = fetchFromGitHub {
-      owner = "jhipster";
-      repo = "prettier-java";
-      tag = "prettier-plugin-java@${finalAttrs.version}";
-      hash = "sha256-Sdd7nE1mgz05W6FF8BSTPbuhcJCnV/rGzrySJSLAT7w=";
-    };
+  src = fetchFromGitHub {
+    owner = "jhipster";
+    repo = "prettier-java";
+    tag = "prettier-plugin-java@${finalAttrs.version}";
+    hash = "sha256-Sdd7nE1mgz05W6FF8BSTPbuhcJCnV/rGzrySJSLAT7w=";
+  };
 
-    # NPV-164 and NPV-166
-    __structuredAttrs = true;
-    strictDeps = true;
+  # NPV-164 and NPV-166
+  __structuredAttrs = true;
+  strictDeps = true;
 
-    yarnOfflineCache = fetchYarnDeps {
-      yarnLock = finalAttrs.src + "/yarn.lock";
-      hash = "sha256-Y3QCh9Dv17eROlZB7Fd8z0io7cbgHasBbK+IgrCCWkY=";
-    };
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-Y3QCh9Dv17eROlZB7Fd8z0io7cbgHasBbK+IgrCCWkY=";
+  };
 
-    nativeBuildInputs = [
-      yarnConfigHook
-      yarnBuildHook
-      yarnInstallHook
-      # Needed for executing package.json scripts
-      nodejs
-    ];
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    # Needed for executing package.json scripts
+    nodejs
+  ];
 
-    buildInputs = [
-      makeBinaryWrapper
-    ];
+  buildInputs = [
+    makeBinaryWrapper
+  ];
 
-    installPhase = ''
-      runHook yarnInstall
+  installPhase = ''
+    runHook yarnInstall
 
-      #Dependancies
-      mkdir -p $out/lib
-      cp -r ./node_modules $out/lib
+    #Dependancies
+    mkdir -p $out/lib
+    cp -r ./node_modules $out/lib
 
-      #Out File
-      cp -r dist $out/
+    #Out File
+    cp -r dist $out/
 
-      makeBinaryWrapper "${lib.getExe prettier}" "$out/bin/prettier-java" \
-        --set NODE_PATH "$out/lib/node_modules" \
-        --add-flags "--plugin" \
-        --add-flags "$out/dist/index.cjs"
-    '';
-    
-    meta = {
-      description = "Prettier with prettier-java preloaded";
-      license = lib.licensesSpdx."Apache-2.0";
-      mainProgram = "prettier-java";
-      maintainers = [
-        lib.maintainers.minksd
-      ];
-    };
-  })
+    makeBinaryWrapper "${lib.getExe prettier}" "$out/bin/prettier-java" \
+      --set NODE_PATH "$out/lib/node_modules" \
+      --add-flags "--plugin" \
+      --add-flags "$out/dist/index.cjs"
+  '';
+
+  meta = {
+    description = "Prettier with prettier-java preloaded";
+    license = lib.licensesSpdx."Apache-2.0";
+    mainProgram = "prettier-java";
+    maintainers = [
+      lib.maintainers.minksd
+    ];
+  };
+})
