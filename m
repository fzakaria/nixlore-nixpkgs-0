From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] beets{,Packages}: rewrite / reform
Date: Thu, 16 Oct 2025 10:15:21 +0000
Message-ID: <452540.patch.d871c165c52d@nixpkgs.nixlore.dev>
In-Reply-To: <452540@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540/commits/d871c165c52d7881b94bb78e772172e047547371
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Promote all beets packages to 1st class Python packages, defined in
  pkgs/development/python-modules/beets* directories.
- Define top-level beets and beets-minimal using `toPythonApplication`
  instead of using `toPythonModule` for python3Packages.beets attribute.
- Add appropriate top-level aliases, and python-aliases
- Make sure nix-update finds the version and hash strings in the correct
  file (main motivation of this commit).
- Remove the mkPlugin function and simply put its contents inline.
---
 pkgs/by-name/be/beets-minimal/package.nix     |   5 +
 pkgs/by-name/be/beets/package.nix             |   5 +
 .../beets-alternatives/default.nix            |  74 +++
 .../python-modules/beets-audible/default.nix  |  60 +++
 .../beets-copyartifacts/default.nix           |  73 +++
 .../python-modules/beets-filetote/default.nix |  86 +++
 .../beets/bash-completion-always-print.patch  |  45 ++
 .../python-modules/beets/default.nix          | 498 ++++++++++++++++++
 pkgs/tools/audio/beets/builtin-plugins.nix    | 186 -------
 pkgs/tools/audio/beets/common.nix             | 269 ----------
 pkgs/tools/audio/beets/default.nix            |  55 --
 .../bash-completion-always-print.patch        |  45 --
 .../audio/beets/plugins/alternatives.nix      |  65 ---
 pkgs/tools/audio/beets/plugins/audible.nix    |  48 --
 .../audio/beets/plugins/copyartifacts.nix     |  62 ---
 pkgs/tools/audio/beets/plugins/filetote.nix   |  77 ---
 pkgs/top-level/aliases.nix                    |   3 +-
 pkgs/top-level/all-packages.nix               |   3 -
 pkgs/top-level/python-aliases.nix             |   3 +
 pkgs/top-level/python-packages.nix            |  16 +-
 20 files changed, 866 insertions(+), 812 deletions(-)
 create mode 100644 pkgs/by-name/be/beets-minimal/package.nix
 create mode 100644 pkgs/by-name/be/beets/package.nix
 create mode 100644 pkgs/development/python-modules/beets-alternatives/default.nix
 create mode 100644 pkgs/development/python-modules/beets-audible/default.nix
 create mode 100644 pkgs/development/python-modules/beets-copyartifacts/default.nix
 create mode 100644 pkgs/development/python-modules/beets-filetote/default.nix
 create mode 100644 pkgs/development/python-modules/beets/bash-completion-always-print.patch
 create mode 100644 pkgs/development/python-modules/beets/default.nix
 delete mode 100644 pkgs/tools/audio/beets/builtin-plugins.nix
 delete mode 100644 pkgs/tools/audio/beets/common.nix
 delete mode 100644 pkgs/tools/audio/beets/default.nix
 delete mode 100644 pkgs/tools/audio/beets/patches/bash-completion-always-print.patch
 delete mode 100644 pkgs/tools/audio/beets/plugins/alternatives.nix
 delete mode 100644 pkgs/tools/audio/beets/plugins/audible.nix
 delete mode 100644 pkgs/tools/audio/beets/plugins/copyartifacts.nix
 delete mode 100644 pkgs/tools/audio/beets/plugins/filetote.nix

diff --git a/pkgs/by-name/be/beets-minimal/package.nix b/pkgs/by-name/be/beets-minimal/package.nix
new file mode 100644
index 000000000000..de0125445743
--- /dev/null
+++ b/pkgs/by-name/be/beets-minimal/package.nix
@@ -0,0 +1,5 @@
+{
+  python3,
+}:
+
+python3.pkgs.toPythonApplication python3.pkgs.beets-minimal
diff --git a/pkgs/by-name/be/beets/package.nix b/pkgs/by-name/be/beets/package.nix
new file mode 100644
index 000000000000..0d8837e0c0d8
--- /dev/null
+++ b/pkgs/by-name/be/beets/package.nix
@@ -0,0 +1,5 @@
+{
+  python3,
+}:
+
+python3.pkgs.toPythonApplication python3.pkgs.beets
diff --git a/pkgs/development/python-modules/beets-alternatives/default.nix b/pkgs/development/python-modules/beets-alternatives/default.nix
new file mode 100644
index 000000000000..29051861646a
--- /dev/null
+++ b/pkgs/development/python-modules/beets-alternatives/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  buildPythonPackage,
+
+  # build-system
+  poetry-core,
+
+  # nativeBuildInputs
+  beets-minimal,
+
+  # tests
+  pytestCheckHook,
+  pytest-cov-stub,
+  mock,
+  pillow,
+  tomli,
+  typeguard,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "beets-alternatives";
+  version = "0.13.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    repo = "beets-alternatives";
+    owner = "geigerzaehler";
+    tag = "v${version}";
+    hash = "sha256-jGHRoBBXqJq0r/Gbp7gkuaEFPVMGE6cqQRi84AHTXxQ=";
+  };
+
+  patches = [
+    # Fixes build failure by ignoring DeprecationWarning during tests.
+    (fetchpatch {
+      url = "https://github.com/geigerzaehler/beets-alternatives/commit/3c15515edfe62d5d6c8f3fb729bf3dcef41c1ffa.patch";
+      hash = "sha256-gZXftDI5PXJ0c65Z1HLABJ2SlDnXU78xxIEt7IGp8RQ=";
+      excludes = [
+        "poetry.lock"
+      ];
+    })
+  ];
+
+  build-system = [
+    poetry-core
+  ];
+
+  nativeBuildInputs = [
+    beets-minimal
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    mock
+    pillow
+    tomli
+    typeguard
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "Beets plugin to manage external files";
+    homepage = "https://github.com/geigerzaehler/beets-alternatives";
+    changelog = "https://github.com/geigerzaehler/beets-alternatives/blob/v${version}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [
+      aszlig
+      lovesegfault
+    ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/beets-audible/default.nix b/pkgs/development/python-modules/beets-audible/default.nix
new file mode 100644
index 000000000000..39b265ac7235
--- /dev/null
+++ b/pkgs/development/python-modules/beets-audible/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  hatchling,
+
+  # native
+  beets,
+
+  # dependencies
+  markdownify,
+  natsort,
+  tldextract,
+
+  # passthru
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "beets-audible";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Neurrone";
+    repo = "beets-audible";
+    rev = "v${version}";
+    hash = "sha256-6rf8U63SW+gwfT7ZdN/ymYKHRs0HSMDTP2ZBfULLsJs=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  nativeBuildInputs = [
+    beets
+  ];
+
+  pythonRelaxDeps = true;
+
+  dependencies = [
+    markdownify
+    natsort
+    tldextract
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Beets-audible: Organize Your Audiobook Collection With Beets";
+    homepage = "https://github.com/Neurrone/beets-audible";
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ jwillikers ];
+  };
+}
diff --git a/pkgs/development/python-modules/beets-copyartifacts/default.nix b/pkgs/development/python-modules/beets-copyartifacts/default.nix
new file mode 100644
index 000000000000..ed7ab0ba8cfe
--- /dev/null
+++ b/pkgs/development/python-modules/beets-copyartifacts/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  setuptools,
+
+  # nativeBuildInputs
+  beets-minimal,
+
+  # dependencies
+  six,
+
+  # tests
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "beets-copyartifacts";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    repo = "beets-copyartifacts";
+    owner = "adammillerio";
+    tag = "v${version}";
+    hash = "sha256-UTZh7T6Z288PjxFgyFxHnPt0xpAH3cnr8/jIrlJhtyU=";
+  };
+
+  postPatch = ''
+    sed -i -e '/namespace_packages/d' setup.py
+    printf 'from pkgutil import extend_path\n__path__ = extend_path(__path__, __name__)\n' >beetsplug/__init__.py
+
+    # beets v2.1.0 compat
+    # <https://github.com/beetbox/beets/commit/0e87389994a9969fa0930ffaa607609d02e286a8>
+    sed -i -e 's/util\.py3_path/os.fsdecode/g' tests/_common.py
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    beets-minimal
+  ];
+
+  dependencies = [
+    six
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pytestFlags = [
+    # This is the same as:
+    #   -r fEs
+    "-rfEs"
+  ];
+
+  meta = {
+    description = "Beets plugin to move non-music files during the import process";
+    homepage = "https://github.com/adammillerio/beets-copyartifacts";
+    changelog = "https://github.com/adammillerio/beets-copyartifacts/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    inherit (beets-minimal.meta) platforms;
+    # Isn't compatible with beets >= 2.3
+    broken = true;
+  };
+}
diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
new file mode 100644
index 000000000000..9b12b86118de
--- /dev/null
+++ b/pkgs/development/python-modules/beets-filetote/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  poetry-core,
+
+  # nativeBuildInputs
+  beets-minimal,
+
+  # tests
+  pytestCheckHook,
+  beets-audible,
+  mediafile,
+  pytest,
+  reflink,
+  toml,
+  typeguard,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "beets-filetote";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gtronset";
+    repo = "beets-filetote";
+    tag = "v${version}";
+    hash = "sha256-5o0Hif0dNavYRH1pa1ZPTnOvk9VPXCU/Lqpg2rKzU/I=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "poetry-core<2.0.0" "poetry-core"
+  '';
+
+  build-system = [
+    poetry-core
+  ];
+
+  nativeBuildInputs = [
+    beets-minimal
+  ];
+
+  dependencies = [
+    mediafile
+    reflink
+    toml
+    typeguard
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    beets-audible
+    mediafile
+    reflink
+    toml
+    typeguard
+    writableTmpDirAsHomeHook
+  ];
+
+  pytestFlags = [
+    # This is the same as:
+    #   -r fEs
+    "-rfEs"
+  ];
+
+  disabledTestPaths = [
+    "tests/test_cli_operation.py"
+    "tests/test_pruning.py"
+    "tests/test_version.py"
+  ];
+
+  meta = {
+    description = "Beets plugin to move non-music files during the import process";
+    homepage = "https://github.com/gtronset/beets-filetote";
+    changelog = "https://github.com/gtronset/beets-filetote/blob/${src.tag}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ dansbandit ];
+    license = lib.licenses.mit;
+    inherit (beets-minimal.meta) platforms;
+    # https://github.com/gtronset/beets-filetote/issues/211
+    broken = true;
+  };
+}
diff --git a/pkgs/development/python-modules/beets/bash-completion-always-print.patch b/pkgs/development/python-modules/beets/bash-completion-always-print.patch
new file mode 100644
index 000000000000..96b175117572
--- /dev/null
+++ b/pkgs/development/python-modules/beets/bash-completion-always-print.patch
@@ -0,0 +1,45 @@
+diff --git i/beets/ui/commands.py w/beets/ui/commands.py
+index ad4f7821..5077191d 100755
+--- i/beets/ui/commands.py
++++ w/beets/ui/commands.py
+@@ -2381,22 +2381,6 @@ default_commands.append(config_cmd)
+ def print_completion(*args):
+     for line in completion_script(default_commands + plugins.commands()):
+         print_(line, end="")
+-    if not any(os.path.isfile(syspath(p)) for p in BASH_COMPLETION_PATHS):
+-        log.warning(
+-            "Warning: Unable to find the bash-completion package. "
+-            "Command line completion might not work."
+-        )
+-
+-
+-BASH_COMPLETION_PATHS = [
+-    b"/etc/bash_completion",
+-    b"/usr/share/bash-completion/bash_completion",
+-    b"/usr/local/share/bash-completion/bash_completion",
+-    # SmartOS
+-    b"/opt/local/share/bash-completion/bash_completion",
+-    # Homebrew (before bash-completion2)
+-    b"/usr/local/etc/bash_completion",
+-]
+ 
+ 
+ def completion_script(commands):
+diff --git i/test/test_ui.py w/test/test_ui.py
+index cae86148..faf266a8 100644
+--- i/test/test_ui.py
++++ w/test/test_ui.py
+@@ -1434,12 +1434,7 @@ class CompletionTest(_common.TestCase, TestHelper):
+         )
+ 
+         # Load bash_completion library.
+-        for path in commands.BASH_COMPLETION_PATHS:
+-            if os.path.exists(syspath(path)):
+-                bash_completion = path
+-                break
+-        else:
+-            self.skipTest("bash-completion script not found")
++        self.skipTest("bash-completion script not found")
+         try:
+             with open(util.syspath(bash_completion), "rb") as f:
+                 tester.stdin.writelines(f)
diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
new file mode 100644
index 000000000000..7ed470f74bd3
--- /dev/null
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -0,0 +1,498 @@
+/*
+  ** To customize the enabled beets plugins, use the pluginOverrides input to the
+  ** derivation.
+  ** Examples:
+  **
+  ** Disabling a builtin plugin:
+  ** python3.pkgs.beets.override {
+  **   pluginOverrides = {
+  **     beatport.enable = false;
+  **   };
+  ** }
+  **
+  ** Enabling an external plugin:
+  ** python3.pkgs.beets.override {
+  **   pluginOverrides = {
+  **     alternatives = {
+  **       enable = true;
+  **       propagatedBuildInputs = [ beets-alternatives ];
+  **     };
+  **   };
+  ** }
+*/
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  beets,
+
+  # build-system
+  poetry-core,
+  poetry-dynamic-versioning,
+
+  # dependencies
+  confuse,
+  gst-python,
+  jellyfish,
+  mediafile,
+  munkres,
+  musicbrainzngs,
+  platformdirs,
+  pyyaml,
+  unidecode,
+  reflink,
+  typing-extensions,
+  lap,
+
+  # native
+  gobject-introspection,
+  sphinxHook,
+  sphinx-design,
+  sphinx-copybutton,
+  pydata-sphinx-theme,
+
+  # buildInputs
+  gst_all_1,
+
+  # plugin deps
+  aacgain,
+  beautifulsoup4,
+  chromaprint,
+  discogs-client,
+  ffmpeg,
+  flac,
+  flask,
+  flask-cors,
+  imagemagick,
+  keyfinder-cli,
+  langdetect,
+  librosa,
+  mp3gain,
+  mp3val,
+  mpd2,
+  pyacoustid,
+  pylast,
+  pyxdg,
+  requests,
+  requests-oauthlib,
+  resampy,
+  soco,
+
+  # configurations
+  extraPatches ? [ ],
+  pluginOverrides ? { },
+  disableAllPlugins ? false,
+  extraDisabledTests ? [ ],
+  extraNativeBuildInputs ? [ ],
+
+  # tests
+  pytestCheckHook,
+  pytest-cov-stub,
+  mock,
+  rarfile,
+  responses,
+  requests-mock,
+  pillow,
+  writableTmpDirAsHomeHook,
+
+  # preCheck
+  bashInteractive,
+  diffPlugins,
+  runtimeShell,
+  writeScript,
+
+  # passthru.tests
+  runCommand,
+}:
+
+buildPythonPackage rec {
+  pname = "beets";
+  version = "2.5.1";
+  src = fetchFromGitHub {
+    owner = "beetbox";
+    repo = "beets";
+    tag = "v${version}";
+    hash = "sha256-H3jcEHyK13+RHVlV4zp+8M3LZ0Jc2FdmAbLpekGozLA=";
+  };
+  pyproject = true;
+
+  patches = [
+    # Bash completion fix for Nix
+    ./bash-completion-always-print.patch
+  ]
+  ++ extraPatches;
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = [
+    confuse
+    gst-python
+    jellyfish
+    mediafile
+    munkres
+    musicbrainzngs
+    platformdirs
+    pyyaml
+    unidecode
+    # Can be built without it, but is useful on btrfs systems, and doesn't
+    # add too much to the closure. See:
+    # https://github.com/NixOS/nixpkgs/issues/437308
+    reflink
+    typing-extensions
+    lap
+  ]
+  ++ (lib.concatMap (p: p.propagatedBuildInputs) (lib.attrValues passthru.plugins.enabled));
+
+  nativeBuildInputs = [
+    gobject-introspection
+    sphinxHook
+    sphinx-design
+    sphinx-copybutton
+    pydata-sphinx-theme
+  ]
+  ++ extraNativeBuildInputs;
+
+  buildInputs = with gst_all_1; [
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+  ];
+
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+  sphinxBuilders = [
+    "html"
+    "man"
+  ];
+  # Causes an installManPage error. Not clear why this directory gets generated
+  # with the manpages. The same directory is observed correctly in
+  # $doc/share/doc/beets-${version}/html
+  preInstallSphinx = ''
+    rm -r .sphinx/man/man/_sphinx_design_static
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/zsh/site-functions
+    cp extra/_beet $out/share/zsh/site-functions/
+  '';
+
+  makeWrapperArgs = [
+    "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\""
+    "--set GST_PLUGIN_SYSTEM_PATH_1_0 \"$GST_PLUGIN_SYSTEM_PATH_1_0\""
+    "--prefix PATH : ${lib.makeBinPath passthru.plugins.wrapperBins}"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    mock
+    rarfile
+    responses
+    requests-mock
+    pillow
+    writableTmpDirAsHomeHook
+  ]
+  ++ passthru.plugins.wrapperBins;
+
+  __darwinAllowLocalNetworking = true;
+
+  disabledTestPaths =
+    passthru.plugins.disabledTestPaths
+    ++ [
+      # touches network
+      "test/plugins/test_aura.py"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Flaky: several tests fail randomly with:
+      # if not self._poll(timeout):
+      #   raise Empty
+      #   _queue.Empty
+      "test/plugins/test_bpd.py"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      # fail on Hydra with `RuntimeError: image cannot be obtained without artresizer backend`
+      "test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio"
+      "test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio_with_percent_margin"
+      "test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio_with_px_margin"
+      "test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_minwidth"
+      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_deinterlaced"
+      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_deinterlaced_and_resized"
+      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_not_resized"
+      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized"
+      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized_and_scaled"
+      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized_but_not_scaled"
+      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_resize"
+    ];
+  disabledTests = extraDisabledTests ++ [
+    # https://github.com/beetbox/beets/issues/5880
+    "test_reject_different_art"
+    # touches network
+    "test_merge_duplicate_album"
+    # The existence of the dependency reflink (see comment above), causes this
+    # test to be run, and it fails in the sandbox.
+    "test_successful_reflink"
+  ];
+
+  # Perform extra "sanity checks", before running pytest tests.
+  preCheck = ''
+    # Check for undefined plugins
+    find beetsplug -mindepth 1 \
+      \! -path 'beetsplug/__init__.py' -a \
+      \( -name '*.py' -o -path 'beetsplug/*/__init__.py' \) -print \
+      | sed -n -re 's|^beetsplug/([^/.]+).*|\1|p' \
+      | sort -u > plugins_available
+    ${diffPlugins (lib.attrNames passthru.plugins.builtins) "plugins_available"}
+
+    export BEETS_TEST_SHELL="${lib.getExe bashInteractive} --norc"
+
+    env EDITOR="${writeScript "beetconfig.sh" ''
+      #!${runtimeShell}
+      cat > "$1" <<CFG
+      plugins: ${lib.concatStringsSep " " (lib.attrNames passthru.plugins.enabled)}
+      CFG
+    ''}" "$out/bin/beet" config -e
+    env EDITOR=true "$out/bin/beet" config -e
+  '';
+
+  passthru = {
+    plugins = {
+      builtins = {
+        absubmit = {
+          deprecated = true;
+          testPaths = [ ];
+        };
+        advancedrewrite = {
+          testPaths = [ ];
+        };
+        acousticbrainz = {
+          deprecated = true;
+          propagatedBuildInputs = [ requests ];
+        };
+        albumtypes = { };
+        aura = {
+          propagatedBuildInputs = [
+            flask
+            flask-cors
+            pillow
+          ];
+        };
+        autobpm = {
+          propagatedBuildInputs = [
+            librosa
+            # An optional dependency of librosa, needed for beets' autobpm
+            resampy
+          ];
+        };
+        badfiles = {
+          testPaths = [ ];
+          wrapperBins = [
+            mp3val
+            flac
+          ];
+        };
+        bareasc = { };
+        beatport.propagatedBuildInputs = [ requests-oauthlib ];
+        bench.testPaths = [ ];
+        bpd.testPaths = [ ];
+        bpm.testPaths = [ ];
+        bpsync.testPaths = [ ];
+        bucket = { };
+        chroma = {
+          propagatedBuildInputs = [ pyacoustid ];
+          testPaths = [ ];
+          wrapperBins = [
+            chromaprint
+          ];
+        };
+        convert.wrapperBins = [ ffmpeg ];
+        deezer = {
+          propagatedBuildInputs = [ requests ];
+          testPaths = [ ];
+        };
+        discogs.propagatedBuildInputs = [
+          discogs-client
+          requests
+        ];
+        duplicates.testPaths = [ ];
+        edit = { };
+        embedart = {
+          propagatedBuildInputs = [ pillow ];
+          wrapperBins = [ imagemagick ];
+        };
+        embyupdate.propagatedBuildInputs = [ requests ];
+        export = { };
+        fetchart = {
+          propagatedBuildInputs = [
+            beautifulsoup4
+            langdetect
+            pillow
+            requests
+          ];
+          wrapperBins = [ imagemagick ];
+        };
+        filefilter = { };
+        fish.testPaths = [ ];
+        freedesktop.testPaths = [ ];
+        fromfilename.testPaths = [ ];
+        ftintitle = { };
+        fuzzy.testPaths = [ ];
+        gmusic.testPaths = [ ];
+        hook = { };
+        ihate = { };
+        importadded = { };
+        importfeeds = { };
+        info = { };
+        inline.testPaths = [ ];
+        ipfs = { };
+        keyfinder.wrapperBins = [ keyfinder-cli ];
+        kodiupdate = {
+          propagatedBuildInputs = [ requests ];
+          testPaths = [ ];
+        };
+        lastgenre.propagatedBuildInputs = [ pylast ];
+        lastimport = {
+          propagatedBuildInputs = [ pylast ];
+          testPaths = [ ];
+        };
+        limit = { };
+        listenbrainz = {
+          testPaths = [ ];
+        };
+        loadext = {
+          propagatedBuildInputs = [ requests ];
+          testPaths = [ ];
+        };
+        lyrics.propagatedBuildInputs = [
+          beautifulsoup4
+          langdetect
+          requests
+        ];
+        mbcollection.testPaths = [ ];
+        mbsubmit = { };
+        mbsync = { };
+        metasync.testPaths = [ ];
+        missing.testPaths = [ ];
+        mpdstats.propagatedBuildInputs = [ mpd2 ];
+        mpdupdate = {
+          propagatedBuildInputs = [ mpd2 ];
+          testPaths = [ ];
+        };
+        musicbrainz = { };
+        parentwork = { };
+        permissions = { };
+        play = { };
+        playlist.propagatedBuildInputs = [ requests ];
+        plexupdate = { };
+        random = { };
+        replace = { };
+        replaygain.wrapperBins = [
+          aacgain
+          ffmpeg
+          mp3gain
+        ];
+        rewrite.testPaths = [ ];
+        scrub.testPaths = [ ];
+        smartplaylist = { };
+        sonosupdate = {
+          propagatedBuildInputs = [ soco ];
+          testPaths = [ ];
+        };
+        spotify = { };
+        subsonicplaylist = {
+          propagatedBuildInputs = [ requests ];
+          testPaths = [ ];
+        };
+        subsonicupdate.propagatedBuildInputs = [ requests ];
+        substitute = {
+          testPaths = [ ];
+        };
+        the = { };
+        thumbnails = {
+          propagatedBuildInputs = [
+            pillow
+            pyxdg
+          ];
+          wrapperBins = [ imagemagick ];
+        };
+        types.testPaths = [ "test/plugins/test_types_plugin.py" ];
+        unimported.testPaths = [ ];
+        web.propagatedBuildInputs = [
+          flask
+          flask-cors
+        ];
+        zero = { };
+        _typing = {
+          testPaths = [ ];
+        };
+        _utils = {
+          testPaths = [ ];
+        };
+      };
+      base = lib.mapAttrs (_: a: { builtin = true; } // a) passthru.plugins.builtins;
+      overrides = lib.mapAttrs (
+        plugName:
+        lib.throwIf (passthru.plugins.builtins.${plugName}.deprecated or false)
+          "beets evaluation error: Plugin ${plugName} was enabled in pluginOverrides, but it has been removed. Remove the override to fix evaluation."
+      ) pluginOverrides;
+      all = lib.mapAttrs (
+        n: a:
+        {
+          name = n;
+          enable = !disableAllPlugins;
+          builtin = false;
+          propagatedBuildInputs = [ ];
+          testPaths = [ "test/plugins/test_${n}.py" ];
+          wrapperBins = [ ];
+        }
+        // a
+      ) (lib.recursiveUpdate passthru.plugins.base passthru.plugins.overrides);
+      enabled = lib.filterAttrs (_: p: p.enable) passthru.plugins.all;
+      disabled = lib.filterAttrs (_: p: !p.enable) passthru.plugins.all;
+      disabledTestPaths = lib.flatten (
+        lib.attrValues (lib.mapAttrs (_: v: v.testPaths) passthru.plugins.disabled)
+      );
+      wrapperBins = lib.concatMap (p: p.wrapperBins) (lib.attrValues passthru.plugins.enabled);
+    };
+    tests = {
+      gstreamer =
+        runCommand "beets-gstreamer-test"
+          {
+            meta.timeout = 60;
+          }
+          ''
+            set -euo pipefail
+            export HOME=$(mktemp -d)
+            mkdir $out
+
+            cat << EOF > $out/config.yaml
+            replaygain:
+              backend: gstreamer
+            EOF
+
+            ${beets}/bin/beet -c $out/config.yaml > /dev/null
+          '';
+    };
+  };
+
+  meta = {
+    description = "Music tagger and library organizer";
+    homepage = "https://beets.io";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      aszlig
+      doronbehar
+      lovesegfault
+      montchr
+      pjones
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "beet";
+  };
+}
diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
deleted file mode 100644
index c3fdf753c72c..000000000000
--- a/pkgs/tools/audio/beets/builtin-plugins.nix
+++ /dev/null
@@ -1,186 +0,0 @@
-{
-  aacgain,
-  chromaprint,
-  ffmpeg,
-  flac,
-  imagemagick,
-  keyfinder-cli,
-  mp3gain,
-  mp3val,
-  python3Packages,
-  version,
-  lib,
-  ...
-}:
-{
-  absubmit = {
-    deprecated = true;
-    testPaths = [ ];
-  };
-  advancedrewrite = {
-    testPaths = [ ];
-  };
-  acousticbrainz = {
-    deprecated = true;
-    propagatedBuildInputs = [ python3Packages.requests ];
-  };
-  albumtypes = { };
-  aura = {
-    propagatedBuildInputs = with python3Packages; [
-      flask
-      flask-cors
-      pillow
-    ];
-  };
-  autobpm = {
-    propagatedBuildInputs = with python3Packages; [
-      librosa
-      # An optional dependency of librosa, needed for beets' autobpm
-      resampy
-    ];
-  };
-  badfiles = {
-    testPaths = [ ];
-    wrapperBins = [
-      mp3val
-      flac
-    ];
-  };
-  bareasc = { };
-  beatport.propagatedBuildInputs = [ python3Packages.requests-oauthlib ];
-  bench.testPaths = [ ];
-  bpd.testPaths = [ ];
-  bpm.testPaths = [ ];
-  bpsync.testPaths = [ ];
-  bucket = { };
-  chroma = {
-    propagatedBuildInputs = [ python3Packages.pyacoustid ];
-    testPaths = [ ];
-    wrapperBins = [
-      chromaprint
-    ];
-  };
-  convert.wrapperBins = [ ffmpeg ];
-  deezer = {
-    propagatedBuildInputs = [ python3Packages.requests ];
-    testPaths = [ ];
-  };
-  discogs.propagatedBuildInputs = with python3Packages; [
-    discogs-client
-    requests
-  ];
-  duplicates.testPaths = [ ];
-  edit = { };
-  embedart = {
-    propagatedBuildInputs = with python3Packages; [ pillow ];
-    wrapperBins = [ imagemagick ];
-  };
-  embyupdate.propagatedBuildInputs = [ python3Packages.requests ];
-  export = { };
-  fetchart = {
-    propagatedBuildInputs = with python3Packages; [
-      beautifulsoup4
-      langdetect
-      pillow
-      requests
-    ];
-    wrapperBins = [ imagemagick ];
-  };
-  filefilter = { };
-  fish.testPaths = [ ];
-  freedesktop.testPaths = [ ];
-  fromfilename.testPaths = [ ];
-  ftintitle = { };
-  fuzzy.testPaths = [ ];
-  gmusic.testPaths = [ ];
-  hook = { };
-  ihate = { };
-  importadded = { };
-  importfeeds = { };
-  info = { };
-  inline.testPaths = [ ];
-  ipfs = { };
-  keyfinder.wrapperBins = [ keyfinder-cli ];
-  kodiupdate = {
-    propagatedBuildInputs = [ python3Packages.requests ];
-    testPaths = [ ];
-  };
-  lastgenre.propagatedBuildInputs = [ python3Packages.pylast ];
-  lastimport = {
-    propagatedBuildInputs = [ python3Packages.pylast ];
-    testPaths = [ ];
-  };
-  limit = { };
-  listenbrainz = {
-    testPaths = [ ];
-  };
-  loadext = {
-    propagatedBuildInputs = [ python3Packages.requests ];
-    testPaths = [ ];
-  };
-  lyrics.propagatedBuildInputs = with python3Packages; [
-    beautifulsoup4
-    langdetect
-    requests
-  ];
-  mbcollection.testPaths = [ ];
-  mbsubmit = { };
-  mbsync = { };
-  metasync.testPaths = [ ];
-  missing.testPaths = [ ];
-  mpdstats.propagatedBuildInputs = [ python3Packages.mpd2 ];
-  mpdupdate = {
-    propagatedBuildInputs = [ python3Packages.mpd2 ];
-    testPaths = [ ];
-  };
-  musicbrainz = { };
-  parentwork = { };
-  permissions = { };
-  play = { };
-  playlist.propagatedBuildInputs = [ python3Packages.requests ];
-  plexupdate = { };
-  random = { };
-  replace = { };
-  replaygain.wrapperBins = [
-    aacgain
-    ffmpeg
-    mp3gain
-  ];
-  rewrite.testPaths = [ ];
-  scrub.testPaths = [ ];
-  smartplaylist = { };
-  sonosupdate = {
-    propagatedBuildInputs = [ python3Packages.soco ];
-    testPaths = [ ];
-  };
-  spotify = { };
-  subsonicplaylist = {
-    propagatedBuildInputs = [ python3Packages.requests ];
-    testPaths = [ ];
-  };
-  subsonicupdate.propagatedBuildInputs = [ python3Packages.requests ];
-  substitute = {
-    testPaths = [ ];
-  };
-  the = { };
-  thumbnails = {
-    propagatedBuildInputs = with python3Packages; [
-      pillow
-      pyxdg
-    ];
-    wrapperBins = [ imagemagick ];
-  };
-  types.testPaths = [ "test/plugins/test_types_plugin.py" ];
-  unimported.testPaths = [ ];
-  web.propagatedBuildInputs = with python3Packages; [
-    flask
-    flask-cors
-  ];
-  zero = { };
-  _typing = {
-    testPaths = [ ];
-  };
-  _utils = {
-    testPaths = [ ];
-  };
-}
diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
deleted file mode 100644
index b2b0887530de..000000000000
--- a/pkgs/tools/audio/beets/common.nix
+++ /dev/null
@@ -1,269 +0,0 @@
-{
-  lib,
-  stdenv,
-  src,
-  version,
-  fetchpatch,
-  bashInteractive,
-  diffPlugins,
-  gobject-introspection,
-  gst_all_1,
-  python3Packages,
-  sphinxHook,
-  writableTmpDirAsHomeHook,
-  runtimeShell,
-  writeScript,
-
-  # plugin deps, used indirectly by the @inputs when we `import ./builtin-plugins.nix`
-  aacgain,
-  chromaprint,
-  essentia-extractor,
-  ffmpeg,
-  flac,
-  imagemagick,
-  keyfinder-cli,
-  mp3gain,
-  mp3val,
-
-  extraPatches ? [ ],
-  pluginOverrides ? { },
-  disableAllPlugins ? false,
-  disabledTests ? [ ],
-  extraNativeBuildInputs ? [ ],
-
-  # tests
-  runCommand,
-  beets,
-}@inputs:
-let
-  inherit (lib) attrNames attrValues concatMap;
-
-  mkPlugin =
-    {
-      name,
-      enable ? !disableAllPlugins,
-      builtin ? false,
-      propagatedBuildInputs ? [ ],
-      testPaths ? [
-        "test/plugins/test_${name}.py"
-      ],
-      wrapperBins ? [ ],
-    }:
-    {
-      inherit
-        name
-        enable
-        builtin
-        propagatedBuildInputs
-        testPaths
-        wrapperBins
-        ;
-    };
-
-  basePlugins = lib.mapAttrs (_: a: { builtin = true; } // a) (import ./builtin-plugins.nix inputs);
-  pluginOverrides' = lib.mapAttrs (
-    plugName:
-    lib.throwIf (basePlugins.${plugName}.deprecated or false)
-      "beets evaluation error: Plugin ${plugName} was enabled in pluginOverrides, but it has been removed. Remove the override to fix evaluation."
-  ) pluginOverrides;
-
-  allPlugins = lib.mapAttrs (n: a: mkPlugin { name = n; } // a) (
-    lib.recursiveUpdate basePlugins pluginOverrides'
-  );
-  builtinPlugins = lib.filterAttrs (_: p: p.builtin) allPlugins;
-  enabledPlugins = lib.filterAttrs (_: p: p.enable) allPlugins;
-  disabledPlugins = lib.filterAttrs (_: p: !p.enable) allPlugins;
-  disabledTestPaths = lib.flatten (attrValues (lib.mapAttrs (_: v: v.testPaths) disabledPlugins));
-
-  pluginWrapperBins = concatMap (p: p.wrapperBins) (attrValues enabledPlugins);
-in
-python3Packages.buildPythonApplication {
-  pname = "beets";
-  inherit src version;
-  pyproject = true;
-
-  patches = [
-  ]
-  ++ extraPatches;
-
-  build-system = [
-    python3Packages.poetry-core
-    python3Packages.poetry-dynamic-versioning
-  ];
-
-  dependencies =
-    with python3Packages;
-    [
-      confuse
-      gst-python
-      jellyfish
-      mediafile
-      munkres
-      musicbrainzngs
-      platformdirs
-      pyyaml
-      unidecode
-      # Can be built without it, but is useful on btrfs systems, and doesn't
-      # add too much to the closure. See:
-      # https://github.com/NixOS/nixpkgs/issues/437308
-      reflink
-      typing-extensions
-      lap
-    ]
-    ++ (concatMap (p: p.propagatedBuildInputs) (attrValues enabledPlugins));
-
-  nativeBuildInputs = [
-    gobject-introspection
-    sphinxHook
-    python3Packages.pydata-sphinx-theme
-    python3Packages.sphinx-design
-    python3Packages.sphinx-copybutton
-  ]
-  ++ extraNativeBuildInputs;
-
-  buildInputs = with gst_all_1; [
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-ugly
-  ];
-
-  outputs = [
-    "out"
-    "doc"
-    "man"
-  ];
-  sphinxBuilders = [
-    "html"
-    "man"
-  ];
-  # Causes an installManPage error. Not clear why this directory gets generated
-  # with the manpages. The same directory is observed correctly in
-  # $doc/share/doc/beets-${version}/html
-  preInstallSphinx = ''
-    rm -r .sphinx/man/man/_sphinx_design_static
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share/zsh/site-functions
-    cp extra/_beet $out/share/zsh/site-functions/
-  '';
-
-  makeWrapperArgs = [
-    "--set GI_TYPELIB_PATH \"$GI_TYPELIB_PATH\""
-    "--set GST_PLUGIN_SYSTEM_PATH_1_0 \"$GST_PLUGIN_SYSTEM_PATH_1_0\""
-    "--prefix PATH : ${lib.makeBinPath pluginWrapperBins}"
-  ];
-
-  nativeCheckInputs =
-    with python3Packages;
-    [
-      pytestCheckHook
-      pytest-cov-stub
-      mock
-      rarfile
-      responses
-      requests-mock
-      pillow
-    ]
-    ++ [
-      writableTmpDirAsHomeHook
-    ]
-    ++ pluginWrapperBins;
-
-  __darwinAllowLocalNetworking = true;
-
-  disabledTestPaths =
-    disabledTestPaths
-    ++ [
-      # touches network
-      "test/plugins/test_aura.py"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Flaky: several tests fail randomly with:
-      # if not self._poll(timeout):
-      #   raise Empty
-      #   _queue.Empty
-      "test/plugins/test_bpd.py"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      # fail on Hydra with `RuntimeError: image cannot be obtained without artresizer backend`
-      "test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio"
-      "test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio_with_percent_margin"
-      "test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_enforce_ratio_with_px_margin"
-      "test/plugins/test_art.py::AlbumArtOperationConfigurationTest::test_minwidth"
-      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_deinterlaced"
-      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_deinterlaced_and_resized"
-      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_not_resized"
-      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized"
-      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized_and_scaled"
-      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_file_resized_but_not_scaled"
-      "test/plugins/test_art.py::AlbumArtPerformOperationTest::test_resize"
-    ];
-  disabledTests = disabledTests ++ [
-    # https://github.com/beetbox/beets/issues/5880
-    "test_reject_different_art"
-    # touches network
-    "test_merge_duplicate_album"
-    # The existence of the dependency reflink (see comment above), causes this
-    # test to be run, and it fails in the sandbox.
-    "test_successful_reflink"
-  ];
-
-  # Perform extra "sanity checks", before running pytest tests.
-  preCheck = ''
-    # Check for undefined plugins
-    find beetsplug -mindepth 1 \
-      \! -path 'beetsplug/__init__.py' -a \
-      \( -name '*.py' -o -path 'beetsplug/*/__init__.py' \) -print \
-      | sed -n -re 's|^beetsplug/([^/.]+).*|\1|p' \
-      | sort -u > plugins_available
-    ${diffPlugins (attrNames builtinPlugins) "plugins_available"}
-
-    export BEETS_TEST_SHELL="${lib.getExe bashInteractive} --norc"
-
-    env EDITOR="${writeScript "beetconfig.sh" ''
-      #!${runtimeShell}
-      cat > "$1" <<CFG
-      plugins: ${lib.concatStringsSep " " (attrNames enabledPlugins)}
-      CFG
-    ''}" "$out/bin/beet" config -e
-    env EDITOR=true "$out/bin/beet" config -e
-  '';
-
-  passthru = {
-    plugins = allPlugins;
-    tests = {
-      gstreamer =
-        runCommand "beets-gstreamer-test"
-          {
-            meta.timeout = 60;
-          }
-          ''
-            set -euo pipefail
-            export HOME=$(mktemp -d)
-            mkdir $out
-
-            cat << EOF > $out/config.yaml
-            replaygain:
-              backend: gstreamer
-            EOF
-            ${beets}/bin/beet -c $out/config.yaml > /dev/null
-          '';
-    };
-  };
-
-  meta = {
-    description = "Music tagger and library organizer";
-    homepage = "https://beets.io";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      aszlig
-      doronbehar
-      lovesegfault
-      montchr
-      pjones
-    ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    mainProgram = "beet";
-  };
-}
diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
deleted file mode 100644
index 39a057cd18c8..000000000000
--- a/pkgs/tools/audio/beets/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  callPackage,
-  config,
-  fetchFromGitHub,
-  python3Packages,
-}:
-/*
-  ** To customize the enabled beets plugins, use the pluginOverrides input to the
-  ** derivation.
-  ** Examples:
-  **
-  ** Disabling a builtin plugin:
-  ** beets.override { pluginOverrides = { beatport.enable = false; }; }
-  **
-  ** Enabling an external plugin:
-  ** beets.override { pluginOverrides = {
-  **   alternatives = { enable = true; propagatedBuildInputs = [ beetsPackages.alternatives ]; };
-  ** }; }
-*/
-let
-  extraPatches = [
-    # Bash completion fix for Nix
-    ./patches/bash-completion-always-print.patch
-  ];
-in
-lib.makeExtensible (
-  self:
-  {
-    beets = self.beets-stable;
-
-    beets-stable = callPackage ./common.nix rec {
-      inherit python3Packages extraPatches;
-      version = "2.5.1";
-      src = fetchFromGitHub {
-        owner = "beetbox";
-        repo = "beets";
-        tag = "v${version}";
-        hash = "sha256-H3jcEHyK13+RHVlV4zp+8M3LZ0Jc2FdmAbLpekGozLA=";
-      };
-    };
-
-    beets-minimal = self.beets.override { disableAllPlugins = true; };
-
-    alternatives = callPackage ./plugins/alternatives.nix { beets = self.beets-minimal; };
-    audible = callPackage ./plugins/audible.nix { beets = self.beets-minimal; };
-    copyartifacts = callPackage ./plugins/copyartifacts.nix { beets = self.beets-minimal; };
-    filetote = callPackage ./plugins/filetote.nix { beets = self.beets-minimal; };
-  }
-  // lib.optionalAttrs config.allowAliases {
-    beets-unstable = lib.warn "beets-unstable was aliased to beets, since upstream releases are frequent nowadays" self.beets;
-
-    extrafiles = throw "extrafiles is unmaintained since 2020 and broken since beets 2.0.0";
-  }
-)
diff --git a/pkgs/tools/audio/beets/patches/bash-completion-always-print.patch b/pkgs/tools/audio/beets/patches/bash-completion-always-print.patch
deleted file mode 100644
index 96b175117572..000000000000
--- a/pkgs/tools/audio/beets/patches/bash-completion-always-print.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff --git i/beets/ui/commands.py w/beets/ui/commands.py
-index ad4f7821..5077191d 100755
---- i/beets/ui/commands.py
-+++ w/beets/ui/commands.py
-@@ -2381,22 +2381,6 @@ default_commands.append(config_cmd)
- def print_completion(*args):
-     for line in completion_script(default_commands + plugins.commands()):
-         print_(line, end="")
--    if not any(os.path.isfile(syspath(p)) for p in BASH_COMPLETION_PATHS):
--        log.warning(
--            "Warning: Unable to find the bash-completion package. "
--            "Command line completion might not work."
--        )
--
--
--BASH_COMPLETION_PATHS = [
--    b"/etc/bash_completion",
--    b"/usr/share/bash-completion/bash_completion",
--    b"/usr/local/share/bash-completion/bash_completion",
--    # SmartOS
--    b"/opt/local/share/bash-completion/bash_completion",
--    # Homebrew (before bash-completion2)
--    b"/usr/local/etc/bash_completion",
--]
- 
- 
- def completion_script(commands):
-diff --git i/test/test_ui.py w/test/test_ui.py
-index cae86148..faf266a8 100644
---- i/test/test_ui.py
-+++ w/test/test_ui.py
-@@ -1434,12 +1434,7 @@ class CompletionTest(_common.TestCase, TestHelper):
-         )
- 
-         # Load bash_completion library.
--        for path in commands.BASH_COMPLETION_PATHS:
--            if os.path.exists(syspath(path)):
--                bash_completion = path
--                break
--        else:
--            self.skipTest("bash-completion script not found")
-+        self.skipTest("bash-completion script not found")
-         try:
-             with open(util.syspath(bash_completion), "rb") as f:
-                 tester.stdin.writelines(f)
diff --git a/pkgs/tools/audio/beets/plugins/alternatives.nix b/pkgs/tools/audio/beets/plugins/alternatives.nix
deleted file mode 100644
index 6085a82064f8..000000000000
--- a/pkgs/tools/audio/beets/plugins/alternatives.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  beets,
-  python3Packages,
-  writableTmpDirAsHomeHook,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "beets-alternatives";
-  version = "0.13.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    repo = "beets-alternatives";
-    owner = "geigerzaehler";
-    tag = "v${version}";
-    hash = "sha256-jGHRoBBXqJq0r/Gbp7gkuaEFPVMGE6cqQRi84AHTXxQ=";
-  };
-
-  patches = [
-    # Fixes build failure by ignoring DeprecationWarning during tests.
-    (fetchpatch {
-      url = "https://github.com/geigerzaehler/beets-alternatives/commit/3c15515edfe62d5d6c8f3fb729bf3dcef41c1ffa.patch";
-      hash = "sha256-gZXftDI5PXJ0c65Z1HLABJ2SlDnXU78xxIEt7IGp8RQ=";
-      excludes = [
-        "poetry.lock"
-      ];
-    })
-  ];
-
-  build-system = [
-    python3Packages.poetry-core
-  ];
-
-  nativeBuildInputs = [
-    beets
-  ];
-
-  nativeCheckInputs =
-    with python3Packages;
-    [
-      pytestCheckHook
-      pytest-cov-stub
-      mock
-      pillow
-      tomli
-      typeguard
-    ]
-    ++ [
-      writableTmpDirAsHomeHook
-    ];
-
-  meta = {
-    description = "Beets plugin to manage external files";
-    homepage = "https://github.com/geigerzaehler/beets-alternatives";
-    changelog = "https://github.com/geigerzaehler/beets-alternatives/blob/v${version}/CHANGELOG.md";
-    maintainers = with lib.maintainers; [
-      aszlig
-      lovesegfault
-    ];
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/tools/audio/beets/plugins/audible.nix b/pkgs/tools/audio/beets/plugins/audible.nix
deleted file mode 100644
index 50176db667cd..000000000000
--- a/pkgs/tools/audio/beets/plugins/audible.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  beets,
-  fetchFromGitHub,
-  lib,
-  nix-update-script,
-  python3Packages,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "beets-audible";
-  version = "1.0.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Neurrone";
-    repo = "beets-audible";
-    rev = "v${version}";
-    hash = "sha256-6rf8U63SW+gwfT7ZdN/ymYKHRs0HSMDTP2ZBfULLsJs=";
-  };
-
-  build-system = with python3Packages; [
-    hatchling
-  ];
-
-  nativeBuildInputs = [
-    beets
-  ];
-
-  pythonRelaxDeps = true;
-
-  dependencies = with python3Packages; [
-    markdownify
-    natsort
-    tldextract
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Beets-audible: Organize Your Audiobook Collection With Beets";
-    homepage = "https://github.com/Neurrone/beets-audible";
-    platforms = with lib.platforms; linux ++ darwin ++ windows;
-    license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ jwillikers ];
-  };
-}
diff --git a/pkgs/tools/audio/beets/plugins/copyartifacts.nix b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
deleted file mode 100644
index 7b873cbc2d42..000000000000
--- a/pkgs/tools/audio/beets/plugins/copyartifacts.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  beets,
-  fetchFromGitHub,
-  python3Packages,
-  writableTmpDirAsHomeHook,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "beets-copyartifacts";
-  version = "0.1.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    repo = "beets-copyartifacts";
-    owner = "adammillerio";
-    tag = "v${version}";
-    hash = "sha256-UTZh7T6Z288PjxFgyFxHnPt0xpAH3cnr8/jIrlJhtyU=";
-  };
-
-  postPatch = ''
-    sed -i -e '/namespace_packages/d' setup.py
-    printf 'from pkgutil import extend_path\n__path__ = extend_path(__path__, __name__)\n' >beetsplug/__init__.py
-
-    # beets v2.1.0 compat
-    # <https://github.com/beetbox/beets/commit/0e87389994a9969fa0930ffaa607609d02e286a8>
-    sed -i -e 's/util\.py3_path/os.fsdecode/g' tests/_common.py
-  '';
-
-  build-system = with python3Packages; [
-    setuptools
-  ];
-
-  nativeBuildInputs = [
-    beets
-  ];
-
-  dependencies = with python3Packages; [
-    six
-  ];
-
-  nativeCheckInputs = [
-    python3Packages.pytestCheckHook
-    writableTmpDirAsHomeHook
-  ];
-
-  pytestFlags = [
-    # This is the same as:
-    #   -r fEs
-    "-rfEs"
-  ];
-
-  meta = {
-    description = "Beets plugin to move non-music files during the import process";
-    homepage = "https://github.com/adammillerio/beets-copyartifacts";
-    changelog = "https://github.com/adammillerio/beets-copyartifacts/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    inherit (beets.meta) platforms;
-    # Isn't compatible with beets >= 2.3
-    broken = true;
-  };
-}
diff --git a/pkgs/tools/audio/beets/plugins/filetote.nix b/pkgs/tools/audio/beets/plugins/filetote.nix
deleted file mode 100644
index 2d52e70430af..000000000000
--- a/pkgs/tools/audio/beets/plugins/filetote.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  beets,
-  beetsPackages,
-  writableTmpDirAsHomeHook,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "beets-filetote";
-  version = "1.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "gtronset";
-    repo = "beets-filetote";
-    tag = "v${version}";
-    hash = "sha256-5o0Hif0dNavYRH1pa1ZPTnOvk9VPXCU/Lqpg2rKzU/I=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail "poetry-core<2.0.0" "poetry-core"
-  '';
-
-  build-system = [
-    python3Packages.poetry-core
-  ];
-
-  nativeBuildInputs = [
-    beets
-  ];
-
-  dependencies = with python3Packages; [
-    mediafile
-    reflink
-    toml
-    typeguard
-  ];
-
-  nativeCheckInputs =
-    with python3Packages;
-    [
-      pytestCheckHook
-      beetsPackages.audible
-      mediafile
-      reflink
-      toml
-      typeguard
-    ]
-    ++ [
-      writableTmpDirAsHomeHook
-    ];
-
-  pytestFlags = [
-    # This is the same as:
-    #   -r fEs
-    "-rfEs"
-  ];
-
-  disabledTestPaths = [
-    "tests/test_cli_operation.py"
-    "tests/test_pruning.py"
-    "tests/test_version.py"
-  ];
-
-  meta = {
-    description = "Beets plugin to move non-music files during the import process";
-    homepage = "https://github.com/gtronset/beets-filetote";
-    changelog = "https://github.com/gtronset/beets-filetote/blob/${src.tag}/CHANGELOG.md";
-    maintainers = with lib.maintainers; [ dansbandit ];
-    license = lib.licenses.mit;
-    inherit (beets.meta) platforms;
-    # https://github.com/gtronset/beets-filetote/issues/211
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d5e3665b289d..084292d5fc22 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -545,7 +545,8 @@ mapAliases {
   beam_nox = throw "beam_nox has been removed in favor of beam_minimal or beamMinimalPackages"; # Added 2025-04-01
   BeatSaberModManager = beatsabermodmanager; # Added 2024-06-12
   beatsabermodmanager = throw "'beatsabermodmanager' has been removed due to lack of upstream maintainenance. Consider using 'bs-manager' instead"; # Added 2025-03-18
-  beets-unstable = beetsPackages.beets-unstable; # Added 2025-09-24
+  beets-unstable = throw "beets-unstable has been removed in favor of beets since upstream is releasing versions frequently nowadays"; # Added 2025-10-16
+  beetsPackages = throw "beetsPackages were replaced with python3.pkgs.beets- prefixed attributes, and top-level beets* attributes"; # Added 2025-10-16
   belcard = throw "'belcard' has been moved to 'linphonePackages.belcard'"; # Added 2025-09-20
   belle-sip = throw "'belle-sip' has been moved to 'linphonePackages.belle-sip'"; # Added 2025-09-20
   belr = throw "'belr' has been moved to 'linphonePackages.belr'"; # Added 2025-09-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b0edba6ed60..704f9a11333f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2327,9 +2327,6 @@ with pkgs;
     usePoppler = true;
   };
 
-  beetsPackages = lib.recurseIntoAttrs (callPackage ../tools/audio/beets { });
-  inherit (beetsPackages) beets;
-
   binlore = callPackage ../development/tools/analysis/binlore { };
 
   birdfont = callPackage ../tools/misc/birdfont { };
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 736591ee02b1..03f55add971b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -110,6 +110,9 @@ mapAliases {
   backports_weakref = throw "backports_weakref has been removed, since we no longer need to backport to python3.3"; # added 2023-07-28
   bash_kernel = bash-kernel; # added 2023-11-10
   beancount_docverif = beancount-docverif; # added 2023-10-08
+  beets-unstable = lib.warn "beets-unstable was aliased to beets, since upstream releases are frequent nowadays" self.beets; # added 2025-10-16;
+  beets-stable = lib.warn "beets-stable was aliased to beets, since upstream releases are frequent nowadays" self.beets; # added 2025-10-16;
+  beets-extrafiles = throw "beets-extrafiles is unmaintained since 2020 and broken since beets 2.0.0";
   bedup = throw "bedup was removed because it was broken and abandoned upstream"; # added 2023-02-04
   bip_utils = bip-utils; # 2023-10-08
   bitcoin-price-api = throw "bitcoin-price-api has been removed, it was using setuptools 2to3 translation feautre, which has been removed in setuptools 58"; # added 2022-02-15
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a65855a2a2aa..2d33913879dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1834,7 +1834,21 @@ self: super: with self; {
 
   beetcamp = callPackage ../development/python-modules/beetcamp { };
 
-  beets = toPythonModule (pkgs.beets.override { python3Packages = self; });
+  beets = callPackage ../development/python-modules/beets {
+    inherit (pkgs) chromaprint;
+  };
+
+  beets-alternatives = callPackage ../development/python-modules/beets-alternatives { };
+
+  beets-audible = callPackage ../development/python-modules/beets-audible { };
+
+  beets-copyartifacts = callPackage ../development/python-modules/beets-copyartifacts { };
+
+  beets-filetote = callPackage ../development/python-modules/beets-filetote { };
+
+  beets-minimal = beets.override {
+    disableAllPlugins = true;
+  };
 
   beewi-smartclim = callPackage ../development/python-modules/beewi-smartclim { };
 
