From: "onatustun" <git@onatustun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bambuddy: 1.2.5.1 -> 1.3.1
Date: Thu, 13 Aug 2026 19:39:44 +0000
Message-ID: <552387.patch.963f7a87448f@nixpkgs.nixlore.dev>
In-Reply-To: <552387@nixpkgs.nixlore.dev>
References: <552387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552387/commits/963f7a87448f53be7866c345be0058c2dc1b4f2c
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bambuddy/package.nix | 153 ++++++++++++++-------------
 1 file changed, 82 insertions(+), 71 deletions(-)

diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
index 7d5af1704d6b..361b426673dd 100644
--- a/pkgs/by-name/ba/bambuddy/package.nix
+++ b/pkgs/by-name/ba/bambuddy/package.nix
@@ -1,28 +1,79 @@
 {
-  fetchFromGitHub,
-  buildNpmPackage,
-  python3,
+  python3Packages,
   stdenv,
+  fetchFromGitHub,
   makeWrapper,
+  buildNpmPackage,
   lib,
-  ffmpeg,
+  ffmpeg-headless,
+  nix-update-script,
 }:
 let
-  version = "1.2.5.1";
+  # https://github.com/maziggy/bambuddy/blob/main/requirements.txt
+  pythonPackages = with python3Packages; [
+    aiofiles
+    aioftp
+    aiosqlite
+    asyncpg
+    asyncssh
+    bcrypt
+    certifi
+    cryptography
+    curl-cffi
+    defusedxml
+    fastapi
+    fast-simplification
+    greenlet
+    httpx
+    ldap3
+    lxml
+    matplotlib
+    networkx
+    numpy
+    opencv4
+    openpyxl
+    paho-mqtt
+    passlib
+    pillow
+    psutil
+    pydantic
+    pydantic-settings
+    pyftpdlib
+    pyjwt
+    pyopenssl
+    pyotp
+    python-multipart
+    pywebpush
+    qrcode
+    reportlab
+    sqlalchemy
+    trimesh
+    uvicorn
+    websockets
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bambuddy";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "maziggy";
     repo = "bambuddy";
-    tag = "v${version}";
-    hash = "sha256-cYDl1QbIMECqE0zkKL92Vnoh1M6PIpVdsb3tGJHYPJ8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iM4JQnh7qWiMkEVfw6yke2JXQN/kR7OP8CLwSrJ3ZhM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
   frontend = buildNpmPackage {
-    pname = "bambuddy-frontend";
-    inherit version src;
+    pname = "${finalAttrs.pname}-frontend";
+    inherit (finalAttrs) version src;
 
-    sourceRoot = "${src.name}/frontend";
-    npmDepsHash = "sha256-v8ejfkuMxnybhdc9CD4Y/UmGCxUDGtVr9KAEQ5a6ca4=";
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+    npmDepsHash = "sha256-0/3Bmhp7HQrI9SxXIfm+bVVw12/GczymFeR1vsNJlQU=";
 
     preBuild = "chmod -R u+w ../static";
 
@@ -36,60 +87,6 @@ let
     '';
   };
 
-  # https://github.com/maziggy/bambuddy/blob/main/requirements.txt
-  python = python3.withPackages (
-    ps: with ps; [
-      aiofiles
-      aioftp
-      aiosqlite
-      asyncpg
-      asyncssh
-      bcrypt
-      certifi
-      cryptography
-      curl-cffi
-      defusedxml
-      fastapi
-      fast-simplification
-      greenlet
-      httpx
-      ldap3
-      lxml
-      matplotlib
-      networkx
-      numpy
-      opencv4
-      openpyxl
-      paho-mqtt
-      passlib
-      pillow
-      psutil
-      pydantic
-      pydantic-settings
-      pyftpdlib
-      pyjwt
-      pyopenssl
-      pyotp
-      python-multipart
-      pywebpush
-      qrcode
-      reportlab
-      sqlalchemy
-      trimesh
-      uvicorn
-      websockets
-    ]
-  );
-in
-stdenv.mkDerivation {
-  pname = "bambuddy";
-  inherit version src;
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [ makeWrapper ];
-
   installPhase = ''
     runHook preInstall
 
@@ -97,26 +94,40 @@ stdenv.mkDerivation {
     cp -r . $out/lib/bambuddy/
 
     rm -rf $out/lib/bambuddy/static
-    ln -s ${frontend} $out/lib/bambuddy/static
+    ln -s ${finalAttrs.frontend} $out/lib/bambuddy/static
 
     mkdir -p $out/bin
 
-    makeWrapper ${lib.getExe' python "uvicorn"} $out/bin/bambuddy \
+    makeWrapper ${lib.getExe' finalAttrs.passthru.python "uvicorn"} $out/bin/bambuddy \
       --chdir "$out/lib/bambuddy" \
       --prefix PYTHONPATH : "$out/lib/bambuddy" \
-      --prefix PATH : ${ffmpeg}/bin \
+      --suffix PATH : ${lib.makeBinPath [ ffmpeg-headless ]} \
       --add-flags "backend.app.main:app"
 
     runHook postInstall
   '';
 
+  passthru = {
+    inherit (finalAttrs) frontend;
+    inherit pythonPackages;
+    python = python3Packages.python.withPackages (_: finalAttrs.passthru.pythonPackages);
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+        "--subpackage"
+        "frontend"
+      ];
+    };
+  };
+
   meta = {
     description = "Self-hosted command center for Bambu Lab";
     homepage = "https://bambuddy.cool/";
-    changelog = "https://github.com/maziggy/bambuddy/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/maziggy/bambuddy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ onatustun ];
     mainProgram = "bambuddy";
-    platforms = with lib.platforms; linux ++ darwin;
+    platforms = with lib.platforms; darwin ++ linux;
   };
-}
+})
