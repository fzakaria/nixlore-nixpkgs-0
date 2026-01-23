From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/28] python3Packages.fontbakery: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:50 +0000
Message-ID: <482889.patch.6e028933173f@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/6e028933173f6b88c5f82f664d48bddbd9e6720d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontbakery/package.nix        |   5 +
 pkgs/by-name/fo/fontbakery/tests.nix          |  21 +++
 pkgs/by-name/fo/fontbakery/unwrapped.nix      | 172 ++++++++++++++++++
 .../python-modules/fontbakery/default.nix     | 172 ------------------
 .../python-modules/fontbakery/tests.nix       |  21 ---
 pkgs/top-level/all-packages.nix               |   2 -
 pkgs/top-level/python-packages.nix            |   2 +-
 7 files changed, 199 insertions(+), 196 deletions(-)
 create mode 100644 pkgs/by-name/fo/fontbakery/package.nix
 create mode 100644 pkgs/by-name/fo/fontbakery/tests.nix
 create mode 100644 pkgs/by-name/fo/fontbakery/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/fontbakery/default.nix
 delete mode 100644 pkgs/development/python-modules/fontbakery/tests.nix

diff --git a/pkgs/by-name/fo/fontbakery/package.nix b/pkgs/by-name/fo/fontbakery/package.nix
new file mode 100644
index 000000000000..1448ebe4d132
--- /dev/null
+++ b/pkgs/by-name/fo/fontbakery/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.fontbakery
diff --git a/pkgs/by-name/fo/fontbakery/tests.nix b/pkgs/by-name/fo/fontbakery/tests.nix
new file mode 100644
index 000000000000..5b9a5fac9c55
--- /dev/null
+++ b/pkgs/by-name/fo/fontbakery/tests.nix
@@ -0,0 +1,21 @@
+{
+  fontbakery,
+  lib,
+  runCommand,
+}:
+
+let
+  inherit (fontbakery) version src;
+in
+
+runCommand "fontbakery-tests" { meta.timeout = 5; } ''
+  # Check the version matches what we packaged.
+  ${lib.getExe fontbakery} --version | grep -q "${version}"
+
+  # Unpack src to get some test fonts.
+  tar -xzf ${src} --strip-components=1 fontbakery-${version}/data/test
+
+  # Run some font checks.
+  ${lib.getExe fontbakery} check-ufo --no-progress --no-colors data/test/test.ufo >>$out
+  # TODO add more
+''
diff --git a/pkgs/by-name/fo/fontbakery/unwrapped.nix b/pkgs/by-name/fo/fontbakery/unwrapped.nix
new file mode 100644
index 000000000000..253af52acd22
--- /dev/null
+++ b/pkgs/by-name/fo/fontbakery/unwrapped.nix
@@ -0,0 +1,172 @@
+{
+  lib,
+  axisregistry,
+  babelfont,
+  beautifulsoup4,
+  beziers,
+  buildPythonPackage,
+  callPackage,
+  cmarkgfm,
+  collidoscope,
+  defcon,
+  dehinter,
+  fetchPypi,
+  font-v,
+  fonttools,
+  freetype-py,
+  gflanguages,
+  gfsubsets,
+  gitMinimal,
+  glyphsets,
+  installShellFiles,
+  jinja2,
+  lxml,
+  munkres,
+  opentypespec,
+  ots-python,
+  packaging,
+  pip-api,
+  protobuf,
+  pytest-xdist,
+  pytestCheckHook,
+  pyyaml,
+  requests-mock,
+  requests,
+  rich,
+  setuptools-scm,
+  setuptools,
+  shaperglot,
+  stringbrewer,
+  toml,
+  ufo2ft,
+  ufolint,
+  ufomerge,
+  unicodedata2,
+  vharfbuzz,
+}:
+
+buildPythonPackage rec {
+  pname = "fontbakery";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-cLQNjrpk8m3Rm1VBC4FNGB7e/E+hjIqcStFSDqfVIk4=";
+  };
+
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+
+  pythonRelaxDeps = [
+    "collidoscope"
+    "freetype-py"
+    "protobuf"
+    "vharfbuzz"
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  dependencies = [
+    axisregistry
+    babelfont
+    beautifulsoup4
+    beziers
+    cmarkgfm
+    collidoscope
+    defcon
+    dehinter
+    font-v
+    fonttools
+    freetype-py
+    gflanguages
+    gfsubsets
+    glyphsets
+    jinja2
+    lxml
+    munkres
+    opentypespec
+    ots-python
+    packaging
+    pip-api
+    protobuf
+    pyyaml
+    requests
+    rich
+    shaperglot
+    stringbrewer
+    toml
+    ufo2ft
+    ufolint
+    ufomerge
+    unicodedata2
+    vharfbuzz
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+    pytestCheckHook
+    pytest-xdist
+    requests-mock
+    ufolint
+  ];
+
+  preCheck = ''
+    # Let the tests invoke 'fontbakery' command.
+    export PATH="$out/bin:$PATH"
+    # font-v tests assume they are running from a git checkout, although they
+    # don't care which one. Create a dummy git repo to satisfy the tests:
+    git init -b main
+    git config user.email test@example.invalid
+    git config user.name Test
+    git commit --allow-empty --message 'Dummy commit for tests'
+  '';
+
+  disabledTests = [
+    # These require network access
+    "test_check_axes_match"
+    "test_check_description_broken_links"
+    "test_check_description_family_update"
+    "test_check_metadata_designer_profiles"
+    "test_check_metadata_has_tags"
+    "test_check_metadata_includes_production_subsets"
+    "test_check_vertical_metrics"
+    "test_check_vertical_metrics_regressions"
+    "test_check_cjk_vertical_metrics"
+    "test_check_cjk_vertical_metrics_regressions"
+    "test_check_fontbakery_version_live_apis"
+    "test_command_check_googlefonts"
+    # AssertionError
+    "test_check_shape_languages"
+    "test_command_config_file"
+    "test_config_override"
+  ];
+
+  disabledTestPaths = [
+    # ValueError: Check 'googlefonts/glyphsets/shape_languages' not found
+    "tests/test_checks_filesize.py"
+    "tests/test_checks_googlefonts_overrides.py"
+  ];
+
+  postInstall = ''
+    installShellCompletion --bash --name fontbakery \
+      snippets/fontbakery.bash-completion
+  '';
+
+  passthru.tests.simple = callPackage ./tests.nix { };
+
+  meta = {
+    description = "Tool for checking the quality of font projects";
+    homepage = "https://github.com/googlefonts/fontbakery";
+    changelog = "https://github.com/fonttools/fontbakery/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "fontbakery";
+    maintainers = with lib.maintainers; [ danc86 ];
+  };
+}
diff --git a/pkgs/development/python-modules/fontbakery/default.nix b/pkgs/development/python-modules/fontbakery/default.nix
deleted file mode 100644
index 253af52acd22..000000000000
--- a/pkgs/development/python-modules/fontbakery/default.nix
+++ /dev/null
@@ -1,172 +0,0 @@
-{
-  lib,
-  axisregistry,
-  babelfont,
-  beautifulsoup4,
-  beziers,
-  buildPythonPackage,
-  callPackage,
-  cmarkgfm,
-  collidoscope,
-  defcon,
-  dehinter,
-  fetchPypi,
-  font-v,
-  fonttools,
-  freetype-py,
-  gflanguages,
-  gfsubsets,
-  gitMinimal,
-  glyphsets,
-  installShellFiles,
-  jinja2,
-  lxml,
-  munkres,
-  opentypespec,
-  ots-python,
-  packaging,
-  pip-api,
-  protobuf,
-  pytest-xdist,
-  pytestCheckHook,
-  pyyaml,
-  requests-mock,
-  requests,
-  rich,
-  setuptools-scm,
-  setuptools,
-  shaperglot,
-  stringbrewer,
-  toml,
-  ufo2ft,
-  ufolint,
-  ufomerge,
-  unicodedata2,
-  vharfbuzz,
-}:
-
-buildPythonPackage rec {
-  pname = "fontbakery";
-  version = "1.1.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-cLQNjrpk8m3Rm1VBC4FNGB7e/E+hjIqcStFSDqfVIk4=";
-  };
-
-  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
-
-  pythonRelaxDeps = [
-    "collidoscope"
-    "freetype-py"
-    "protobuf"
-    "vharfbuzz"
-  ];
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  dependencies = [
-    axisregistry
-    babelfont
-    beautifulsoup4
-    beziers
-    cmarkgfm
-    collidoscope
-    defcon
-    dehinter
-    font-v
-    fonttools
-    freetype-py
-    gflanguages
-    gfsubsets
-    glyphsets
-    jinja2
-    lxml
-    munkres
-    opentypespec
-    ots-python
-    packaging
-    pip-api
-    protobuf
-    pyyaml
-    requests
-    rich
-    shaperglot
-    stringbrewer
-    toml
-    ufo2ft
-    ufolint
-    ufomerge
-    unicodedata2
-    vharfbuzz
-  ];
-
-  nativeCheckInputs = [
-    gitMinimal
-    pytestCheckHook
-    pytest-xdist
-    requests-mock
-    ufolint
-  ];
-
-  preCheck = ''
-    # Let the tests invoke 'fontbakery' command.
-    export PATH="$out/bin:$PATH"
-    # font-v tests assume they are running from a git checkout, although they
-    # don't care which one. Create a dummy git repo to satisfy the tests:
-    git init -b main
-    git config user.email test@example.invalid
-    git config user.name Test
-    git commit --allow-empty --message 'Dummy commit for tests'
-  '';
-
-  disabledTests = [
-    # These require network access
-    "test_check_axes_match"
-    "test_check_description_broken_links"
-    "test_check_description_family_update"
-    "test_check_metadata_designer_profiles"
-    "test_check_metadata_has_tags"
-    "test_check_metadata_includes_production_subsets"
-    "test_check_vertical_metrics"
-    "test_check_vertical_metrics_regressions"
-    "test_check_cjk_vertical_metrics"
-    "test_check_cjk_vertical_metrics_regressions"
-    "test_check_fontbakery_version_live_apis"
-    "test_command_check_googlefonts"
-    # AssertionError
-    "test_check_shape_languages"
-    "test_command_config_file"
-    "test_config_override"
-  ];
-
-  disabledTestPaths = [
-    # ValueError: Check 'googlefonts/glyphsets/shape_languages' not found
-    "tests/test_checks_filesize.py"
-    "tests/test_checks_googlefonts_overrides.py"
-  ];
-
-  postInstall = ''
-    installShellCompletion --bash --name fontbakery \
-      snippets/fontbakery.bash-completion
-  '';
-
-  passthru.tests.simple = callPackage ./tests.nix { };
-
-  meta = {
-    description = "Tool for checking the quality of font projects";
-    homepage = "https://github.com/googlefonts/fontbakery";
-    changelog = "https://github.com/fonttools/fontbakery/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    mainProgram = "fontbakery";
-    maintainers = with lib.maintainers; [ danc86 ];
-  };
-}
diff --git a/pkgs/development/python-modules/fontbakery/tests.nix b/pkgs/development/python-modules/fontbakery/tests.nix
deleted file mode 100644
index 5b9a5fac9c55..000000000000
--- a/pkgs/development/python-modules/fontbakery/tests.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  fontbakery,
-  lib,
-  runCommand,
-}:
-
-let
-  inherit (fontbakery) version src;
-in
-
-runCommand "fontbakery-tests" { meta.timeout = 5; } ''
-  # Check the version matches what we packaged.
-  ${lib.getExe fontbakery} --version | grep -q "${version}"
-
-  # Unpack src to get some test fonts.
-  tar -xzf ${src} --strip-components=1 fontbakery-${version}/data/test
-
-  # Run some font checks.
-  ${lib.getExe fontbakery} check-ufo --no-progress --no-colors data/test/test.ufo >>$out
-  # TODO add more
-''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2a0f0e0a4f9..6a441c0c3278 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -991,8 +991,6 @@ with pkgs;
     enableWsi = true;
   };
 
-  fontbakery = with python3Packages; toPythonApplication fontbakery;
-
   genealogos-api = genealogos-cli.override {
     crate = "api";
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 558cde246b42..fa401c25a80a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5823,7 +5823,7 @@ self: super: with self; {
 
   fontawesomefree = callPackage ../development/python-modules/fontawesomefree { };
 
-  fontbakery = callPackage ../development/python-modules/fontbakery { };
+  fontbakery = callPackage ../by-name/fo/fontbakery/unwrapped.nix { };
 
   fontfeatures = callPackage ../development/python-modules/fontfeatures { };
 
