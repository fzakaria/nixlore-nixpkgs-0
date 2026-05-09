From: "Skullman-G" <skullmanslashgames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yubal: init at 0.7.2
Date: Sat, 09 May 2026 09:29:35 +0000
Message-ID: <518335.patch.34f8ced5b3aa@nixpkgs.nixlore.dev>
In-Reply-To: <518335@nixpkgs.nixlore.dev>
References: <518335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518335/commits/34f8ced5b3aa057d4415d11892691cf8e7fdcda8
X-GitHub-Login: Skullman-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubal/api.nix     | 36 ++++++++++++++++
 pkgs/by-name/yu/yubal/cli.nix     | 35 +++++++++++++++
 pkgs/by-name/yu/yubal/package.nix | 72 +++++++++++++++++++++++++++++++
 pkgs/by-name/yu/yubal/web.nix     | 71 ++++++++++++++++++++++++++++++
 4 files changed, 214 insertions(+)
 create mode 100644 pkgs/by-name/yu/yubal/api.nix
 create mode 100644 pkgs/by-name/yu/yubal/cli.nix
 create mode 100644 pkgs/by-name/yu/yubal/package.nix
 create mode 100644 pkgs/by-name/yu/yubal/web.nix

diff --git a/pkgs/by-name/yu/yubal/api.nix b/pkgs/by-name/yu/yubal/api.nix
new file mode 100644
index 000000000000..e0306a6aeab8
--- /dev/null
+++ b/pkgs/by-name/yu/yubal/api.nix
@@ -0,0 +1,36 @@
+{
+  yubal,
+  python312Packages,
+}:
+
+with python312Packages;
+buildPythonPackage {
+  pname = yubal.pname + "-api";
+  inherit (yubal) version src;
+  sourceRoot = "source/packages/api";
+  pyproject = true;
+
+  build-system = [
+    uv-build
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.23,<0.10.0" "uv-build" \
+      --replace-fail "alembic>=1.18.3" "alembic"
+  '';
+
+  pythonImportsCheck = [ "yubal_api" ];
+
+  dependencies = [
+    alembic
+    croniter
+    fastapi
+    rich
+    pydantic-settings
+    sqlmodel
+    tzdata
+    uvicorn
+    yubal.yubal-cli
+  ];
+}
diff --git a/pkgs/by-name/yu/yubal/cli.nix b/pkgs/by-name/yu/yubal/cli.nix
new file mode 100644
index 000000000000..ec32306b3c44
--- /dev/null
+++ b/pkgs/by-name/yu/yubal/cli.nix
@@ -0,0 +1,35 @@
+{
+  yubal,
+  python312Packages,
+}:
+
+with python312Packages;
+buildPythonPackage {
+  pname = yubal.pname + "-cli";
+  inherit (yubal) version src;
+  sourceRoot = "source/packages/yubal";
+  pyproject = true;
+
+  build-system = [
+    uv-build
+  ];
+
+  pythonImportsCheck = [ "yubal" ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.23,<0.10.0" "uv-build"
+  '';
+
+  dependencies = [
+    ytmusicapi
+    pydantic
+    yt-dlp
+    pathvalidate
+    rapidfuzz
+    mediafile
+    httpx
+    unidecode
+    numpy_1
+  ];
+}
diff --git a/pkgs/by-name/yu/yubal/package.nix b/pkgs/by-name/yu/yubal/package.nix
new file mode 100644
index 000000000000..3123c4db746c
--- /dev/null
+++ b/pkgs/by-name/yu/yubal/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python312Packages,
+  callPackage,
+  python312,
+  makeWrapper,
+  ffmpeg,
+  rsgain,
+}:
+
+with python312Packages;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yubal";
+  version = "0.7.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "guillevc";
+    repo = "yubal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SO3KFUDOCBQ7BSf5PujiQ0RaHyiuuIOrmBsw/i0OsF0=";
+  };
+
+  web = callPackage ./web.nix { };
+
+  yubal-cli = callPackage ./cli.nix { };
+
+  yubal-api = callPackage ./api.nix { };
+
+  pythonEnv = python312.withPackages (ps: [
+    finalAttrs.yubal-api
+  ]);
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    ffmpeg
+    rsgain
+  ];
+
+  installPhase = ''
+    mkdir -p $out/web
+    cp -r ${finalAttrs.web}/dist $out/web
+
+    makeWrapper ${finalAttrs.pythonEnv}/bin/python $out/bin/yubal \
+      --add-flags "-m yubal_api" \
+      --set-default YUBAL_ROOT $out \
+      --set-default YUBAL_CONFIG ./config \
+      --set-default YUBAL_DATA ./data \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          ffmpeg
+          rsgain
+        ]
+      }
+  '';
+
+  meta = with lib; {
+    description = "Self-hosted YouTube Music downloader. Tags, organizes, and keeps playlists in sync.";
+    homepage = "https://github.com/guillevc/yubal";
+    mainProgram = "yubal";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.skullgirl ];
+  };
+})
diff --git a/pkgs/by-name/yu/yubal/web.nix b/pkgs/by-name/yu/yubal/web.nix
new file mode 100644
index 000000000000..1322bc2f6cd9
--- /dev/null
+++ b/pkgs/by-name/yu/yubal/web.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  bun,
+  nodejs,
+  git,
+  yubal,
+}:
+
+let
+  node_modules = stdenv.mkDerivation {
+    inherit (yubal) version;
+    pname = yubal.pname + "-web-node_modules";
+    nativeBuildInputs = [
+      bun
+      nodejs
+    ];
+    phases = [
+      "buildPhase"
+      "installPhase"
+    ];
+
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+      "GIT_PROXY_COMMAND"
+      "SOCKS_SERVER"
+    ];
+
+    buildPhase = ''
+      cp ${yubal.src}/web/package.json package.json
+      cp ${yubal.src}/web/bun.lock bun.lock
+      bun install --no-progress --frozen-lockfile
+    '';
+
+    installPhase = ''
+      mkdir -p $out/node_modules
+      cp -R node_modules/. $out/node_modules/
+    '';
+
+    outputHash =
+      {
+        x86_64-linux = "sha256-UxKGFOtlQuoFSG/yDCpzdD0KudaqUAYQMg4EocxHl2M=";
+        aarch64-linux = "sha256-5Pt1QoRp5CkFSWKIN2B+cv2AD0MOQ0uEeeEKLN/JnJ0=";
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+in
+
+stdenv.mkDerivation {
+  inherit (yubal) version src;
+  pname = yubal.pname + "-web";
+  buildInputs = [
+    bun
+    nodejs
+    git
+  ];
+  sourceRoot = "source/web";
+
+  buildPhase = ''
+    mkdir -p node_modules
+    cp -R ${node_modules}/node_modules/. node_modules/
+    patchShebangs node_modules
+    bun run build
+  '';
+
+  installPhase = ''
+    mkdir -p $out/dist
+    cp -r dist/* $out/dist/
+  '';
+}
