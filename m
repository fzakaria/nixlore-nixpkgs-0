From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] freqtrade: init at 2026.10
Date: Thu, 09 Jul 2026 18:39:05 +0000
Message-ID: <540082.patch.7acb7f9f4a6c@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082/commits/7acb7f9f4a6ccbaf5034771bcc1653be0f9ac7ca
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freqtrade/client.nix       |  36 +++++++
 pkgs/by-name/fr/freqtrade/frequi.nix       |  48 ++++++++++
 pkgs/by-name/fr/freqtrade/ft-pandas-ta.nix |  46 +++++++++
 pkgs/by-name/fr/freqtrade/package.nix      | 104 +++++++++++++++++++++
 pkgs/by-name/fr/freqtrade/technical.nix    |  32 +++++++
 5 files changed, 266 insertions(+)
 create mode 100644 pkgs/by-name/fr/freqtrade/client.nix
 create mode 100644 pkgs/by-name/fr/freqtrade/frequi.nix
 create mode 100644 pkgs/by-name/fr/freqtrade/ft-pandas-ta.nix
 create mode 100644 pkgs/by-name/fr/freqtrade/package.nix
 create mode 100644 pkgs/by-name/fr/freqtrade/technical.nix

diff --git a/pkgs/by-name/fr/freqtrade/client.nix b/pkgs/by-name/fr/freqtrade/client.nix
new file mode 100644
index 000000000000..e2257a0c7748
--- /dev/null
+++ b/pkgs/by-name/fr/freqtrade/client.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  wheel,
+  python-rapidjson,
+  ccxt,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "freqtrade-client";
+  version = "2026.10";
+  src = fetchFromGitHub {
+    owner = "freqtrade";
+    repo = "freqtrade";
+    tag = finalAttrs.version;
+    hash = "sha256-L/iZC4kKsQjgKw3X3uK7ZeMsjsS/Y9miJfj5dy1jfWA=";
+    rootDir = "ft_client";
+  };
+  pyproject = true;
+  build-system = [
+    setuptools
+    wheel
+  ];
+  dependencies = [
+    ccxt.pinnedDeps.requests
+    python-rapidjson
+  ];
+  meta = {
+    description = "Provides a minimal rest client for the freqtrade rest api.";
+    homepage = "https://github.com/freqtrade/freqtrade/tree/develop/ft_client";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ n0099 ];
+  };
+})
diff --git a/pkgs/by-name/fr/freqtrade/frequi.nix b/pkgs/by-name/fr/freqtrade/frequi.nix
new file mode 100644
index 000000000000..b5420d08d97e
--- /dev/null
+++ b/pkgs/by-name/fr/freqtrade/frequi.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  git,
+  nodejs,
+  dart-sass,
+  pnpm_12,
+  pnpmConfigHook,
+  fetchPnpmDeps,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "frequi";
+  version = "3.2.1";
+  src = fetchFromGitHub {
+    owner = "freqtrade";
+    repo = "frequi";
+    tag = finalAttrs.version;
+    hash = "sha256-Z3gW8+rPYM/THdS2jgo44xCW1XUIj5TDAEFqsa31mC4=";
+  };
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_12; # https://github.com/freqtrade/frequi/blob/fc11114c1ba6d6d412137bc4f6f60c7ad7cd1ab7/package.json#L68
+    fetcherVersion = 4;
+    hash = "sha256-ltrRILUNgyBzg5U6RLGq5fZ0K34dnynDFxmpBUPdMiQ=";
+  };
+  nativeBuildInputs = [
+    git # https://github.com/freqtrade/frequi/blob/7d8a81c1022fa39dffbcd69f45a01767259dd4de/vite.config.ts#L12
+    nodejs
+    pnpm_12
+    pnpmConfigHook
+  ];
+  buildPhase = ''
+    # https://github.com/sass/embedded-host-node/issues/334
+    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
+      --replace-fail 'compilerCommand = (() => {' 'compilerCommand = (() => { return ["${lib.getExe dart-sass}"];'
+    mkdir $out
+    pnpm run build --outDir $out
+  '';
+  meta = {
+    description = "Freqtrade UI - Frontend for Freqtrade";
+    homepage = "https://github.com/freqtrade/frequi";
+    changelog = "https://github.com/freqtrade/frequi/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ n0099 ];
+  };
+})
diff --git a/pkgs/by-name/fr/freqtrade/ft-pandas-ta.nix b/pkgs/by-name/fr/freqtrade/ft-pandas-ta.nix
new file mode 100644
index 000000000000..5abec4e12279
--- /dev/null
+++ b/pkgs/by-name/fr/freqtrade/ft-pandas-ta.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  fetchPypi,
+  wheel,
+  numpy,
+  pandas,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ft-pandas-ta";
+  version = "0.3.16";
+  src = fetchFromGitHub {
+    owner = "freqtrade";
+    repo = "pandas-ta";
+    tag = finalAttrs.version;
+    hash = "sha256-xT8/42BU27ZEGjQsfXF/5N2N+NrAJZrAQ2MM1hcetvc=";
+  };
+  pyproject = true;
+  build-system = [
+    (setuptools.overridePythonAttrs rec {
+      # https://github.com/freqtrade/pandas-ta/commit/cf1b52b2de85525c299654d8f1e6dd607f4acaa1
+      # https://github.com/freqtrade/pandas-ta/commit/9d7218ed6a120804bd56e3e0381a58a9c2b52720
+      version = "75.6.0";
+      src = fetchPypi {
+        pname = "setuptools";
+        inherit version;
+        hash = "sha256-gZkiJVjffIYhavT4TDDps0ph2LoZNmzJFEJM29KCUvY=";
+      };
+    })
+    wheel
+  ];
+  dependencies = [
+    numpy
+    pandas
+  ];
+  meta = {
+    description = "An easy to use Python 3 Pandas Extension with 130+ Technical Analysis Indicators.";
+    homepage = "https://github.com/freqtrade/pandas-ta";
+    changelog = "https://github.com/freqtrade/pandas-ta/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ n0099 ];
+  };
+})
diff --git a/pkgs/by-name/fr/freqtrade/package.nix b/pkgs/by-name/fr/freqtrade/package.nix
new file mode 100644
index 000000000000..3bde5935aafa
--- /dev/null
+++ b/pkgs/by-name/fr/freqtrade/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  withFreqUI ? true,
+}:
+
+let
+  ft-pandas-ta = python3Packages.callPackage ./ft-pandas-ta.nix { };
+  technical = python3Packages.callPackage ./technical.nix { };
+  freqtrade-client = python3Packages.callPackage ./client.nix { };
+  frequi = python3Packages.callPackage ./frequi.nix { };
+  dedupedDeps =
+    with rec {
+      inherit (python3Packages)
+        ccxt
+        httpcore
+        starlette
+        ;
+      inherit (ccxt.pinnedDeps) certifi idna;
+    }; rec {
+      anyio = python3Packages.anyio.override { inherit idna; };
+      httpx = python3Packages.httpx.override {
+        inherit certifi idna anyio;
+        httpcore = httpcore.override { inherit certifi; };
+      };
+      fastapi = python3Packages.fastapi.override { starlette = starlette.override { inherit anyio; }; };
+    };
+in
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "freqtrade";
+  version = "2026.10";
+  src = fetchFromGitHub {
+    owner = "freqtrade";
+    repo = "freqtrade";
+    tag = finalAttrs.version;
+    hash = "sha256-APolLFb1GQ+vKsv8fuB91WANRRWftuWQfCZLGTwdacM=";
+  };
+  pyproject = true;
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+  dependencies = with python3Packages; [
+    ccxt
+    sqlalchemy
+    (python-telegram-bot.override { inherit (dedupedDeps) httpx; })
+    humanize
+    cachetools
+    ccxt.pinnedDeps.requests
+    dedupedDeps.httpx
+    ccxt.pinnedDeps.urllib3
+    ccxt.pinnedDeps.certifi
+    jsonschema
+    scipy
+    numpy
+    pandas
+    bottleneck
+    numexpr
+    ta-lib
+    ft-pandas-ta
+    technical
+    tabulate
+    (pycoingecko.override { inherit (ccxt.pinnedDeps) requests; })
+    python-rapidjson
+    orjson
+    jinja2
+    questionary
+    prompt-toolkit
+    joblib
+    cloudpickle
+    rich
+    pyarrow
+    dedupedDeps.fastapi
+    pydantic
+    pyjwt
+    websockets
+    uvicorn
+    psutil
+    schedule
+    janus
+    ast-comments
+    aiofiles
+    ccxt.pinnedDeps.aiohttp
+    cryptography
+    sdnotify
+    python-dateutil
+    pytz
+    packaging
+    freqtrade-client
+  ];
+  postInstall = lib.optionalString withFreqUI ''
+    # https://github.com/freqtrade/freqtrade/blob/064e67c42af3c4026d123990f992ac42f7ee3cde/freqtrade/commands/deploy_commands.py#L117
+    ln -s ${frequi} $out/${python3Packages.python.sitePackages}/freqtrade/rpc/api_server/ui/installed
+  '';
+  meta = {
+    description = "Free, open source crypto trading bot";
+    longDescription = "Freqtrade is a free and open source crypto trading bot written in Python. It is designed to support all major exchanges and be controlled via Telegram or webUI. It contains backtesting, plotting and money management tools as well as strategy optimization by machine learning.";
+    homepage = "https://www.freqtrade.io";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ n0099 ];
+    mainProgram = "freqtrade";
+  };
+})
diff --git a/pkgs/by-name/fr/freqtrade/technical.nix b/pkgs/by-name/fr/freqtrade/technical.nix
new file mode 100644
index 000000000000..0ad71f19fc46
--- /dev/null
+++ b/pkgs/by-name/fr/freqtrade/technical.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  ta-lib,
+  pandas,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "technical";
+  version = "1.7.0";
+  src = fetchFromGitHub {
+    owner = "freqtrade";
+    repo = "technical";
+    tag = finalAttrs.version;
+    hash = "sha256-Ltab9QTiyH3lSCbHTi+MO2F6joMb1CJjQ6hCznCmP1w=";
+  };
+  pyproject = true;
+  build-system = [ setuptools ];
+  dependencies = [
+    ta-lib
+    pandas
+  ];
+  meta = {
+    description = "Various indicators developed or collected for the Freqtrade";
+    homepage = "https://github.com/freqtrade/technical";
+    changelog = "https://github.com/freqtrade/technical/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ n0099 ];
+  };
+})
