From: "Skullman-G" <skullmanslashgames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yubal: init at 0.9.0
Date: Sun, 07 Jun 2026 21:25:19 +0000
Message-ID: <529261.patch.72e8732519d7@nixpkgs.nixlore.dev>
In-Reply-To: <529261@nixpkgs.nixlore.dev>
References: <529261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529261/commits/72e8732519d758303f0e590e7696ef949b276c9e
X-GitHub-Login: Skullman-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubal/api.nix     | 36 +++++++++++++++
 pkgs/by-name/yu/yubal/cli.nix     | 74 +++++++++++++++++++++++++++++++
 pkgs/by-name/yu/yubal/package.nix | 72 ++++++++++++++++++++++++++++++
 pkgs/by-name/yu/yubal/web.nix     | 71 +++++++++++++++++++++++++++++
 4 files changed, 253 insertions(+)
 create mode 100644 pkgs/by-name/yu/yubal/api.nix
 create mode 100644 pkgs/by-name/yu/yubal/cli.nix
 create mode 100644 pkgs/by-name/yu/yubal/package.nix
 create mode 100644 pkgs/by-name/yu/yubal/web.nix

diff --git a/pkgs/by-name/yu/yubal/api.nix b/pkgs/by-name/yu/yubal/api.nix
new file mode 100644
index 000000000000..37f7479cac6a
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
+      --replace-fail "uv_build>=0.9.23,<0.12.0" "uv-build" \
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
index 000000000000..2702a419480b
--- /dev/null
+++ b/pkgs/by-name/yu/yubal/cli.nix
@@ -0,0 +1,74 @@
+{
+  yubal,
+  deno,
+  python312Packages,
+  fetchPypi,
+}:
+with python312Packages;
+let
+  deno_wrapper = buildPythonPackage rec {
+    pname = "deno";
+    version = "2.8.2";
+
+    propagatedBuildInputs = [
+      deno
+    ];
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-2XAQxgZqSol13Wy0R+IU2zOksBUUQ6c/dAs9Y5NcSr4=";
+    };
+
+    postPatch = ''
+            python <<EOF
+      from pathlib import Path
+
+      p = Path("scripts/hatch_build.py")
+      text = p.read_text()
+
+      old = """deno = download_deno_bin(
+                  Path(self.directory),
+                  os.environ.get("DENO_VERSION", self.metadata.version),
+                  zname,
+              )"""
+
+      new = """deno = Path("${deno}/bin/deno")"""
+
+      p.write_text(text.replace(old, new))
+      EOF
+    '';
+
+    pyproject = true;
+    build-system = [ hatchling ];
+  };
+in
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
+      --replace-fail "uv_build>=0.9.23,<0.12.0" "uv-build"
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
+    deno_wrapper
+  ];
+}
diff --git a/pkgs/by-name/yu/yubal/package.nix b/pkgs/by-name/yu/yubal/package.nix
new file mode 100644
index 000000000000..b1ed55120a92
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
+  version = "0.9.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "guillevc";
+    repo = "yubal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OYmEmg1pupCobG4ui0vcZPaZNRzKDTBbBO/XAkwuWXw=";
+  };
+
+  web = callPackage ./web.nix { yubal = finalAttrs; };
+
+  yubal-cli = callPackage ./cli.nix { yubal = finalAttrs; };
+
+  yubal-api = callPackage ./api.nix { yubal = finalAttrs; };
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
index 000000000000..0ea7822cca81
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
+        x86_64-linux = "sha256-JKgSEtkqopgRPEZ1eUFSoepFFFabHeJ5VJIMjdmVxpU=";
+        aarch64-linux = "sha256-pJMpSfF481aF9+3VzLOILGTwMzqX+AiIsrOnC0nI3X0=";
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
