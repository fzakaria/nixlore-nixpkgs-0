From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] paperless-ngx: format and sort
Date: Mon, 18 Aug 2025 01:11:20 +0000
Message-ID: <434598.patch.0de3cbd1a210@nixpkgs.nixlore.dev>
In-Reply-To: <434598@nixpkgs.nixlore.dev>
References: <434598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434598/commits/0de3cbd1a2100263ad66b81e622f5ea4218ef7cd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 104 +++++++++++-----------
 1 file changed, 50 insertions(+), 54 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 2b253fd5bc69..9291d2d9f08f 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -68,73 +68,69 @@ let
     poppler-utils
   ];
 
-  frontend =
-    let
-      frontendSrc = src + "/src-ui";
-    in
-    stdenv.mkDerivation rec {
-      pname = "paperless-ngx-frontend";
-      inherit version;
+  frontend = stdenv.mkDerivation (finalAttrs: {
+    pname = "paperless-ngx-frontend";
+    inherit version;
 
-      src = frontendSrc;
+    src = src + "/src-ui";
 
-      pnpmDeps = pnpm.fetchDeps {
-        inherit pname version src;
-        fetcherVersion = 1;
-        hash = "sha256-VtYYwpMXPAC3g1OESnw3dzLTwiGqJBQcicFZskEucok=";
-      };
+    pnpmDeps = pnpm.fetchDeps {
+      inherit (finalAttrs) pname version src;
+      fetcherVersion = 1;
+      hash = "sha256-VtYYwpMXPAC3g1OESnw3dzLTwiGqJBQcicFZskEucok=";
+    };
 
-      nativeBuildInputs = [
-        node-gyp
-        nodejs_20
-        pkg-config
-        pnpm.configHook
-        python3
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        xcbuild
-      ];
+    nativeBuildInputs = [
+      node-gyp
+      nodejs_20
+      pkg-config
+      pnpm.configHook
+      python3
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      xcbuild
+    ];
 
-      buildInputs = [
-        pango
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        giflib
-      ];
+    buildInputs = [
+      pango
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      giflib
+    ];
 
-      CYPRESS_INSTALL_BINARY = "0";
-      NG_CLI_ANALYTICS = "false";
+    CYPRESS_INSTALL_BINARY = "0";
+    NG_CLI_ANALYTICS = "false";
 
-      buildPhase = ''
-        runHook preBuild
+    buildPhase = ''
+      runHook preBuild
 
-        pushd node_modules/canvas
-        node-gyp rebuild
-        popd
+      pushd node_modules/canvas
+      node-gyp rebuild
+      popd
 
-        pnpm run build --configuration production
+      pnpm run build --configuration production
 
-        runHook postBuild
-      '';
+      runHook postBuild
+    '';
 
-      doCheck = true;
-      checkPhase = ''
-        runHook preCheck
+    doCheck = true;
+    checkPhase = ''
+      runHook preCheck
 
-        pnpm run test
+      pnpm run test
 
-        runHook postCheck
-      '';
+      runHook postCheck
+    '';
 
-      installPhase = ''
-        runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-        mkdir -p $out/lib/paperless-ui
-        mv ../src/documents/static/frontend $out/lib/paperless-ui/
+      mkdir -p $out/lib/paperless-ui
+      mv ../src/documents/static/frontend $out/lib/paperless-ui/
 
-        runHook postInstall
-      '';
-    };
+      runHook postInstall
+    '';
+  });
 in
 python.pkgs.buildPythonApplication rec {
   pname = "paperless-ngx";
@@ -323,9 +319,9 @@ python.pkgs.buildPythonApplication rec {
 
   passthru = {
     inherit
-      python
-      path
       frontend
+      path
+      python
       tesseract5
       ;
     nltkData = with nltk-data; [
