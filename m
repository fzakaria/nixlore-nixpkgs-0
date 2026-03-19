From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastflix: init at 6.2.1
Date: Thu, 19 Mar 2026 22:12:26 +0000
Message-ID: <501444.patch.a5410a3734dc@nixpkgs.nixlore.dev>
In-Reply-To: <501444@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444/commits/a5410a3734dcbe6cb39f07fec7e526d733e86a10
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
Assisted-by: Claude Code (claude-fable-5)
---
 pkgs/by-name/fa/fastflix/package.nix          | 124 ++++++++++++++++++
 .../ffmpeg-normalize/default.nix              |  66 ++++++++++
 .../python-modules/iso639-lang/default.nix    |  36 +++++
 .../python-modules/pgsrip/default.nix         |  64 +++++++++
 .../python-modules/reusables/default.nix      |  51 +++++++
 pkgs/top-level/python-packages.nix            |   8 ++
 6 files changed, 349 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastflix/package.nix
 create mode 100644 pkgs/development/python-modules/ffmpeg-normalize/default.nix
 create mode 100644 pkgs/development/python-modules/iso639-lang/default.nix
 create mode 100644 pkgs/development/python-modules/pgsrip/default.nix
 create mode 100644 pkgs/development/python-modules/reusables/default.nix

diff --git a/pkgs/by-name/fa/fastflix/package.nix b/pkgs/by-name/fa/fastflix/package.nix
new file mode 100644
index 000000000000..ed1d4964603d
--- /dev/null
+++ b/pkgs/by-name/fa/fastflix/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  qt6,
+  ffmpeg,
+  mkvtoolnix,
+  tesseract,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "fastflix";
+  version = "6.2.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cdgriffith";
+    repo = "FastFlix";
+    tag = version;
+    hash = "sha256-vlMS3Grqp6Ys1++711lwRuFC4LhcyrHtU/S3MGB4riY=";
+  };
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwayland
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    babelfish
+    chardet
+    cleanit
+    colorama
+    coloredlogs
+    ffmpeg-normalize
+    iso639-lang
+    mistune
+    opencv-python
+    packaging
+    pathvalidate
+    pgsrip
+    platformdirs
+    psutil
+    pydantic
+    pyside6
+    pysrt
+    pytesseract
+    python-box
+    requests
+    reusables
+    ruamel-yaml
+    setuptools
+    trakit
+  ];
+
+  pythonRelaxDeps = [
+    "chardet"
+    "mistune"
+    "pathvalidate"
+    "platformdirs"
+    "psutil"
+    "pyside6"
+    "python-box"
+  ];
+
+  dontWrapQtApps = true;
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      ffmpeg
+      mkvtoolnix
+      tesseract
+    ])
+  ];
+
+  # qtWrapperArgs only exists as a shell array, so it has to be appended here
+  # rather than spliced into makeWrapperArgs (which __structuredAttrs turns
+  # into a real array, suppressing word splitting and expansion).
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    ffmpeg
+  ];
+
+  disabledTests = [
+    # requires network and asserts the checked-out version is newer than the
+    # latest upstream release, which can never hold for a tagged release
+    "test_version"
+  ];
+
+  # CI=true is upstream's own switch to skip the local-only integration
+  # encodes in tests/test_local_encode.py
+  preCheck = ''
+    export CI=true
+    export QT_QPA_PLATFORM=offscreen
+  '';
+
+  pythonImportsCheck = [ "fastflix" ];
+
+  meta = {
+    description = "Simple and friendly GUI for encoding videos";
+    homepage = "https://github.com/cdgriffith/FastFlix";
+    changelog = "https://github.com/cdgriffith/FastFlix/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sophronesis ];
+    platforms = lib.platforms.linux;
+    mainProgram = "fastflix";
+  };
+}
diff --git a/pkgs/development/python-modules/ffmpeg-normalize/default.nix b/pkgs/development/python-modules/ffmpeg-normalize/default.nix
new file mode 100644
index 000000000000..04d91b197b4f
--- /dev/null
+++ b/pkgs/development/python-modules/ffmpeg-normalize/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  tqdm,
+  ffmpeg-progress-yield,
+  colorlog,
+  mutagen,
+  ffmpeg,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "ffmpeg-normalize";
+  version = "1.37.3";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "slhck";
+    repo = "ffmpeg-normalize";
+    tag = "v${version}";
+    hash = "sha256-KhkGBsuLMNtbo51M1ljIjn6OWSGQasEg2XoS1f1xpoo=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.14,<0.9.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    tqdm
+    ffmpeg-progress-yield
+    colorlog
+    mutagen
+  ];
+
+  pythonRelaxDeps = [ "colorlog" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ffmpeg
+  ];
+
+  # Tests require network access and specific ffmpeg features
+  doCheck = false;
+
+  pythonImportsCheck = [ "ffmpeg_normalize" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Normalize audio via ffmpeg";
+    homepage = "https://github.com/slhck/ffmpeg-normalize";
+    changelog = "https://github.com/slhck/ffmpeg-normalize/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "ffmpeg-normalize";
+    maintainers = with lib.maintainers; [ sophronesis ];
+  };
+}
diff --git a/pkgs/development/python-modules/iso639-lang/default.nix b/pkgs/development/python-modules/iso639-lang/default.nix
new file mode 100644
index 000000000000..3ab1e8357a63
--- /dev/null
+++ b/pkgs/development/python-modules/iso639-lang/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "iso639-lang";
+  version = "2.6.3";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "LBeaudoux";
+    repo = "iso639";
+    tag = "v${version}";
+    hash = "sha256-ORqSrf84b/ddpCUi9e43ur6C+XcJjQGM+fmJ8e/wFus=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "iso639" ];
+
+  meta = {
+    description = "Fast, comprehensive ISO 639 library for individual languages and language groups";
+    homepage = "https://github.com/LBeaudoux/iso639";
+    changelog = "https://github.com/LBeaudoux/iso639/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sophronesis ];
+  };
+}
diff --git a/pkgs/development/python-modules/pgsrip/default.nix b/pkgs/development/python-modules/pgsrip/default.nix
new file mode 100644
index 000000000000..e1ff237ea983
--- /dev/null
+++ b/pkgs/development/python-modules/pgsrip/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build dependencies
+  poetry-core,
+
+  # dependencies
+  babelfish,
+  cleanit,
+  click,
+  numpy,
+  opencv-python,
+  pysrt,
+  pytesseract,
+  setuptools,
+  trakit,
+}:
+
+buildPythonPackage rec {
+  pname = "pgsrip";
+  version = "0.1.12";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ratoaq2";
+    repo = "pgsrip";
+    tag = version;
+    hash = "sha256-8UzElhMdhjZERdogtAbkcfw67blk9lOTQ09vjF5SXm4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    babelfish
+    cleanit
+    click
+    numpy
+    opencv-python
+    pysrt
+    pytesseract
+    setuptools
+    trakit
+  ];
+
+  pythonRelaxDeps = true;
+
+  # no tests in the tagged release (the test suite on main postdates 0.1.12)
+  doCheck = false;
+
+  pythonImportsCheck = [ "pgsrip" ];
+
+  meta = {
+    description = "Rip your PGS subtitles";
+    homepage = "https://github.com/ratoaq2/pgsrip";
+    changelog = "https://github.com/ratoaq2/pgsrip/releases/tag/${version}";
+    license = lib.licenses.mit;
+    mainProgram = "pgsrip";
+    maintainers = with lib.maintainers; [ sophronesis ];
+  };
+}
diff --git a/pkgs/development/python-modules/reusables/default.nix b/pkgs/development/python-modules/reusables/default.nix
new file mode 100644
index 000000000000..c34ef8042cfd
--- /dev/null
+++ b/pkgs/development/python-modules/reusables/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  rarfile,
+  unar,
+}:
+
+buildPythonPackage rec {
+  pname = "reusables";
+  version = "1.0.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cdgriffith";
+    repo = "Reusables";
+    tag = version;
+    hash = "sha256-l8nARlyLPMLZnIdV5IT2HeZ8duUA94cc2jWEVrBJ5wc=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    rarfile
+    # rarfile has no built-in extractor and expects unrar/unar/bsdtar/7z on
+    # PATH; unar is free and, unlike bsdtar, extracts the test fixture without
+    # CRC errors
+    unar
+  ];
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # binds a local TCP socket, which the darwin sandbox denies
+    "test_server_and_download"
+  ];
+
+  pythonImportsCheck = [ "reusables" ];
+
+  meta = {
+    description = "Commonly consumed code commodities for Python";
+    homepage = "https://github.com/cdgriffith/Reusables";
+    changelog = "https://github.com/cdgriffith/Reusables/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sophronesis ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd83296adaea..cd4b0bf0259b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5917,6 +5917,8 @@ self: super: with self; {
 
   ffcv = callPackage ../development/python-modules/ffcv { };
 
+  ffmpeg-normalize = callPackage ../development/python-modules/ffmpeg-normalize { };
+
   ffmpeg-progress-yield = callPackage ../development/python-modules/ffmpeg-progress-yield { };
 
   ffmpeg-python = callPackage ../development/python-modules/ffmpeg-python { };
@@ -8240,6 +8242,8 @@ self: super: with self; {
 
   iso4217 = callPackage ../development/python-modules/iso4217 { };
 
+  iso639-lang = callPackage ../development/python-modules/iso639-lang { };
+
   iso8601 = callPackage ../development/python-modules/iso8601 { };
 
   isocodes = callPackage ../development/python-modules/isocodes { };
@@ -13088,6 +13092,8 @@ self: super: with self; {
 
   pgspecial = callPackage ../development/python-modules/pgspecial { };
 
+  pgsrip = callPackage ../development/python-modules/pgsrip { };
+
   pgvector = callPackage ../development/python-modules/pgvector { };
 
   phart = callPackage ../development/python-modules/phart { };
@@ -17708,6 +17714,8 @@ self: super: with self; {
 
   returns = callPackage ../development/python-modules/returns { };
 
+  reusables = callPackage ../development/python-modules/reusables { };
+
   reuse = callPackage ../development/python-modules/reuse { };
 
   reverse-geocode = callPackage ../development/python-modules/reverse-geocode { };
