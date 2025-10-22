From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: migrate python3Packages to by-name
Date: Wed, 22 Oct 2025 19:08:21 +0000
Message-ID: <454647.patch.38f3ca749f91@nixpkgs.nixlore.dev>
In-Reply-To: <454647@nixpkgs.nixlore.dev>
References: <454647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454647/commits/38f3ca749f9179d60c812ce57931f72c6e399aed
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-annex-remote-googledrive/default.nix  | 50 --------------
 .../version-management/gita/default.nix       | 44 -------------
 .../pass-git-helper/default.nix               | 47 -------------
 .../silver-platter/default.nix                | 66 -------------------
 pkgs/by-name/aw/aws-mfa/package.nix           | 51 ++++++++++++++
 pkgs/by-name/fu/fusesoc/package.nix           | 49 ++++++++++++++
 .../git-annex-remote-googledrive/package.nix  | 43 ++++++++++++
 pkgs/by-name/gi/gita/package.nix              | 42 ++++++++++++
 pkgs/by-name/mp/mpy-utils/package.nix         | 30 +++++++++
 pkgs/by-name/ne/networkd-notify/package.nix   | 61 +++++++++++++++++
 pkgs/by-name/pa/pass-git-helper/package.nix   | 42 ++++++++++++
 pkgs/by-name/si/silver-platter/package.nix    | 59 +++++++++++++++++
 pkgs/tools/admin/aws-mfa/default.nix          | 53 ---------------
 pkgs/tools/misc/mpy-utils/default.nix         | 32 ---------
 .../networking/networkd-notify/default.nix    | 63 ------------------
 .../package-management/fusesoc/default.nix    | 56 ----------------
 pkgs/top-level/all-packages.nix               | 22 -------
 17 files changed, 377 insertions(+), 433 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-annex-remote-googledrive/default.nix
 delete mode 100644 pkgs/applications/version-management/gita/default.nix
 delete mode 100644 pkgs/applications/version-management/pass-git-helper/default.nix
 delete mode 100644 pkgs/applications/version-management/silver-platter/default.nix
 create mode 100644 pkgs/by-name/aw/aws-mfa/package.nix
 create mode 100644 pkgs/by-name/fu/fusesoc/package.nix
 create mode 100644 pkgs/by-name/gi/git-annex-remote-googledrive/package.nix
 create mode 100644 pkgs/by-name/gi/gita/package.nix
 create mode 100644 pkgs/by-name/mp/mpy-utils/package.nix
 create mode 100644 pkgs/by-name/ne/networkd-notify/package.nix
 create mode 100644 pkgs/by-name/pa/pass-git-helper/package.nix
 create mode 100644 pkgs/by-name/si/silver-platter/package.nix
 delete mode 100644 pkgs/tools/admin/aws-mfa/default.nix
 delete mode 100644 pkgs/tools/misc/mpy-utils/default.nix
 delete mode 100644 pkgs/tools/networking/networkd-notify/default.nix
 delete mode 100644 pkgs/tools/package-management/fusesoc/default.nix

diff --git a/pkgs/applications/version-management/git-annex-remote-googledrive/default.nix b/pkgs/applications/version-management/git-annex-remote-googledrive/default.nix
deleted file mode 100644
index 0802769513e3..000000000000
--- a/pkgs/applications/version-management/git-annex-remote-googledrive/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  annexremote,
-  buildPythonApplication,
-  drivelib,
-  fetchPypi,
-  gitpython,
-  humanfriendly,
-  tenacity,
-  setuptools,
-  distutils,
-}:
-
-buildPythonApplication rec {
-  pname = "git-annex-remote-googledrive";
-  version = "1.3.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0rwjcdvfgzdlfgrn1rrqwwwiqqzyh114qddrbfwd46ld5spry6r1";
-  };
-
-  build-system = [ setuptools ];
-
-  propagatedBuildInputs = [
-    annexremote
-    drivelib
-    gitpython
-    tenacity
-    humanfriendly
-    distutils
-  ];
-
-  # while git-annex does come with a testremote command that *could* be used,
-  # testing this special remote obviously depends on authenticating with google
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "git_annex_remote_googledrive"
-  ];
-
-  meta = with lib; {
-    description = "Git-annex special remote for Google Drive";
-    homepage = "https://github.com/Lykos153/git-annex-remote-googledrive";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ gravndal ];
-    mainProgram = "git-annex-remote-googledrive";
-  };
-}
diff --git a/pkgs/applications/version-management/gita/default.nix b/pkgs/applications/version-management/gita/default.nix
deleted file mode 100644
index 9eff4a03486b..000000000000
--- a/pkgs/applications/version-management/gita/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  pyyaml,
-  setuptools,
-  installShellFiles,
-}:
-
-buildPythonApplication rec {
-  version = "0.16.6.1";
-  format = "setuptools";
-  pname = "gita";
-
-  src = fetchFromGitHub {
-    sha256 = "sha256-kPyk13yd4rc63Nh73opuHsCTj4DgYAVfro8To96tteA=";
-    rev = "v${version}";
-    repo = "gita";
-    owner = "nosarthur";
-  };
-
-  propagatedBuildInputs = [
-    pyyaml
-    setuptools
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  # 3 of the tests are failing
-  doCheck = false;
-
-  postInstall = ''
-    installShellCompletion --bash --name gita ${src}/.gita-completion.bash
-    installShellCompletion --zsh --name gita ${src}/.gita-completion.zsh
-  '';
-
-  meta = with lib; {
-    description = "Command-line tool to manage multiple git repos";
-    homepage = "https://github.com/nosarthur/gita";
-    license = licenses.mit;
-    maintainers = with maintainers; [ seqizz ];
-    mainProgram = "gita";
-  };
-}
diff --git a/pkgs/applications/version-management/pass-git-helper/default.nix b/pkgs/applications/version-management/pass-git-helper/default.nix
deleted file mode 100644
index 1267fc3d2516..000000000000
--- a/pkgs/applications/version-management/pass-git-helper/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  pyxdg,
-  pytestCheckHook,
-  pytest-cov-stub,
-  pytest-mock,
-  setuptools,
-}:
-
-buildPythonApplication rec {
-  pname = "pass-git-helper";
-  version = "4.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "languitar";
-    repo = "pass-git-helper";
-    tag = "v${version}";
-    sha256 = "sha256-SAMndgcxBa7wymXbOwRGcoogFfzpFFIZ0tF4NSCXpjw=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ pyxdg ];
-
-  env.HOME = "$TMPDIR";
-
-  pythonImportsCheck = [ "passgithelper" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-cov-stub
-    pytest-mock
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/languitar/pass-git-helper";
-    description = "Git credential helper interfacing with pass, the standard unix password manager";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      hmenke
-    ];
-    mainProgram = "pass-git-helper";
-  };
-}
diff --git a/pkgs/applications/version-management/silver-platter/default.nix b/pkgs/applications/version-management/silver-platter/default.nix
deleted file mode 100644
index e99884ebe5a8..000000000000
--- a/pkgs/applications/version-management/silver-platter/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  buildPythonApplication,
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  setuptools,
-  setuptools-rust,
-  rustPlatform,
-  cargo,
-  rustc,
-  breezy,
-  dulwich,
-  jinja2,
-  libiconv,
-  openssl,
-  pyyaml,
-  ruamel-yaml,
-}:
-
-buildPythonApplication rec {
-  pname = "silver-platter";
-  version = "0.5.20";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jelmer";
-    repo = "silver-platter";
-    rev = version;
-    hash = "sha256-k+C4jrC4FO/yy9Eb6x4lv1zyyp/eGkpMcDqZ0KoxfBs=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-hZQfzaLvHSN/hGR5vn+/2TRH6GwDTTp+UcnePXY7JlM=";
-  };
-
-  propagatedBuildInputs = [
-    setuptools
-    breezy
-    dulwich
-    jinja2
-    pyyaml
-    ruamel-yaml
-  ];
-  nativeBuildInputs = [
-    setuptools-rust
-    rustPlatform.cargoSetupHook
-    cargo
-    rustc
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
-  pythonImportsCheck = [ "silver_platter" ];
-
-  meta = with lib; {
-    description = "Automate the creation of merge proposals for scriptable changes";
-    homepage = "https://jelmer.uk/code/silver-platter";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ lukegb ];
-    mainProgram = "svp";
-  };
-}
diff --git a/pkgs/by-name/aw/aws-mfa/package.nix b/pkgs/by-name/aw/aws-mfa/package.nix
new file mode 100644
index 000000000000..722dd410729a
--- /dev/null
+++ b/pkgs/by-name/aw/aws-mfa/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "aws-mfa";
+  version = "0.0.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "broamski";
+    repo = "aws-mfa";
+    rev = version;
+    hash = "sha256-XhnDri7QV8esKtx0SttWAvevE3SH2Yj2YMq/P4K6jK4=";
+  };
+
+  patches = [
+    # https://github.com/broamski/aws-mfa/pull/87
+    (fetchpatch {
+      name = "remove-duplicate-script.patch";
+      url = "https://github.com/broamski/aws-mfa/commit/0d1624022c71cb92bb4436964b87f0b2ffd677ec.patch";
+      hash = "sha256-Bv8ffPbDysz87wLg2Xip+0yxaBfbEmu+x6fSXI8BVjA=";
+    })
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    boto3
+  ];
+
+  # package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "awsmfa"
+  ];
+
+  meta = with lib; {
+    description = "Manage AWS MFA Security Credentials";
+    mainProgram = "aws-mfa";
+    homepage = "https://github.com/broamski/aws-mfa";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/fu/fusesoc/package.nix b/pkgs/by-name/fu/fusesoc/package.nix
new file mode 100644
index 000000000000..edbffdc3f641
--- /dev/null
+++ b/pkgs/by-name/fu/fusesoc/package.nix
@@ -0,0 +1,49 @@
+{
+  python3Packages,
+  fetchPypi,
+  lib,
+  iverilog,
+  verilator,
+  gnumake,
+}:
+python3Packages.buildPythonPackage rec {
+  pname = "fusesoc";
+  version = "2.2.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-M36bXBgY8hR33AVDlHoH8PZJG2Bi0KOEI07IMns7R4w=";
+  };
+
+  nativeBuildInputs = with python3Packages; [ setuptools-scm ];
+
+  dependencies = with python3Packages; [
+    edalize
+    fastjsonschema
+    pyparsing
+    pyyaml
+    simplesat
+    ipyxact
+  ];
+
+  pythonImportsCheck = [ "fusesoc" ];
+
+  makeWrapperArgs = [
+    "--suffix PATH : ${
+      lib.makeBinPath [
+        iverilog
+        verilator
+        gnumake
+      ]
+    }"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/olofk/fusesoc";
+    description = "Package manager and build tools for HDL code";
+    maintainers = with maintainers; [ genericnerdyusername ];
+    license = licenses.bsd3;
+    mainProgram = "fusesoc";
+  };
+}
diff --git a/pkgs/by-name/gi/git-annex-remote-googledrive/package.nix b/pkgs/by-name/gi/git-annex-remote-googledrive/package.nix
new file mode 100644
index 000000000000..0911145b906b
--- /dev/null
+++ b/pkgs/by-name/gi/git-annex-remote-googledrive/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "git-annex-remote-googledrive";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0rwjcdvfgzdlfgrn1rrqwwwiqqzyh114qddrbfwd46ld5spry6r1";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    annexremote
+    drivelib
+    gitpython
+    tenacity
+    humanfriendly
+    distutils
+  ];
+
+  # while git-annex does come with a testremote command that *could* be used,
+  # testing this special remote obviously depends on authenticating with google
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "git_annex_remote_googledrive"
+  ];
+
+  meta = with lib; {
+    description = "Git-annex special remote for Google Drive";
+    homepage = "https://github.com/Lykos153/git-annex-remote-googledrive";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ gravndal ];
+    mainProgram = "git-annex-remote-googledrive";
+  };
+}
diff --git a/pkgs/by-name/gi/gita/package.nix b/pkgs/by-name/gi/gita/package.nix
new file mode 100644
index 000000000000..58e01af67a53
--- /dev/null
+++ b/pkgs/by-name/gi/gita/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+python3Packages.buildPythonApplication rec {
+  version = "0.16.6.1";
+  format = "setuptools";
+  pname = "gita";
+
+  src = fetchFromGitHub {
+    sha256 = "sha256-kPyk13yd4rc63Nh73opuHsCTj4DgYAVfro8To96tteA=";
+    rev = "v${version}";
+    repo = "gita";
+    owner = "nosarthur";
+  };
+
+  dependencies = with python3Packages; [
+    pyyaml
+    setuptools
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # 3 of the tests are failing
+  doCheck = false;
+
+  postInstall = ''
+    installShellCompletion --bash --name gita ${src}/.gita-completion.bash
+    installShellCompletion --zsh --name gita ${src}/.gita-completion.zsh
+  '';
+
+  meta = with lib; {
+    description = "Command-line tool to manage multiple git repos";
+    homepage = "https://github.com/nosarthur/gita";
+    license = licenses.mit;
+    maintainers = with maintainers; [ seqizz ];
+    mainProgram = "gita";
+  };
+}
diff --git a/pkgs/by-name/mp/mpy-utils/package.nix b/pkgs/by-name/mp/mpy-utils/package.nix
new file mode 100644
index 000000000000..a79791bdfdc0
--- /dev/null
+++ b/pkgs/by-name/mp/mpy-utils/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mpy-utils";
+  version = "0.1.13";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-die8hseaidhs9X7mfFvV8C8zn0uyw08gcHNqmjl+2Z4=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    fusepy
+    pyserial
+  ];
+
+  meta = with lib; {
+    description = "MicroPython development utility programs";
+    homepage = "https://github.com/nickzoic/mpy-utils";
+    license = licenses.mit;
+    maintainers = with maintainers; [ aciceri ];
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/by-name/ne/networkd-notify/package.nix b/pkgs/by-name/ne/networkd-notify/package.nix
new file mode 100644
index 000000000000..cc3a0d7b35b0
--- /dev/null
+++ b/pkgs/by-name/ne/networkd-notify/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchFromGitLab,
+  python3Packages,
+  systemd,
+  wirelesstools,
+  wrapGAppsNoGuiHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "networkd-notify";
+  version = "unstable-2022-11-29";
+  # There is no setup.py, just a single Python script.
+  format = "other";
+
+  src = fetchFromGitLab {
+    owner = "wavexx";
+    repo = pname;
+    rev = "c2f3e71076a0f51c097064b1eb2505a361c7cc0e";
+    hash = "sha256-fanP1EWERT2Jy4OnMo8OMdR9flginYUgMw+XgmDve3o=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsNoGuiHook
+  ];
+
+  dependencies = with python3Packages; [
+    dbus-python
+    pygobject3
+  ];
+
+  patchPhase = ''
+    sed -i \
+      -e '/^NETWORKCTL = /c\NETWORKCTL = ["${systemd}/bin/networkctl"]' \
+      -e '/^IWCONFIG = /c\IWCONFIG = ["${wirelesstools}/bin/iwconfig"]' \
+      networkd-notify
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -D networkd-notify -t "$out/bin/"
+    install -D -m0644 networkd-notify.desktop -t "$out/share/applications/"
+  '';
+
+  # Let the Python wrapper add gappsWrapperArgs, to avoid two layers of wrapping.
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    description = "Desktop notification integration for systemd-networkd";
+    mainProgram = "networkd-notify";
+    homepage = "https://gitlab.com/wavexx/networkd-notify";
+    maintainers = with maintainers; [ danc86 ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/pa/pass-git-helper/package.nix b/pkgs/by-name/pa/pass-git-helper/package.nix
new file mode 100644
index 000000000000..5552ad500974
--- /dev/null
+++ b/pkgs/by-name/pa/pass-git-helper/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pass-git-helper";
+  version = "4.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "languitar";
+    repo = "pass-git-helper";
+    tag = "v${version}";
+    sha256 = "sha256-SAMndgcxBa7wymXbOwRGcoogFfzpFFIZ0tF4NSCXpjw=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [ pyxdg ];
+
+  env.HOME = "$TMPDIR";
+
+  pythonImportsCheck = [ "passgithelper" ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-mock
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/languitar/pass-git-helper";
+    description = "Git credential helper interfacing with pass, the standard unix password manager";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [
+      hmenke
+    ];
+    mainProgram = "pass-git-helper";
+  };
+}
diff --git a/pkgs/by-name/si/silver-platter/package.nix b/pkgs/by-name/si/silver-platter/package.nix
new file mode 100644
index 000000000000..4834f13ab601
--- /dev/null
+++ b/pkgs/by-name/si/silver-platter/package.nix
@@ -0,0 +1,59 @@
+{
+  python3Packages,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  rustPlatform,
+  cargo,
+  rustc,
+  libiconv,
+  openssl,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "silver-platter";
+  version = "0.5.20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jelmer";
+    repo = "silver-platter";
+    rev = version;
+    hash = "sha256-k+C4jrC4FO/yy9Eb6x4lv1zyyp/eGkpMcDqZ0KoxfBs=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-hZQfzaLvHSN/hGR5vn+/2TRH6GwDTTp+UcnePXY7JlM=";
+  };
+
+  dependencies = with python3Packages; [
+    setuptools
+    breezy
+    dulwich
+    jinja2
+    pyyaml
+    ruamel-yaml
+  ];
+  nativeBuildInputs = [
+    python3Packages.setuptools-rust
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
+  pythonImportsCheck = [ "silver_platter" ];
+
+  meta = with lib; {
+    description = "Automate the creation of merge proposals for scriptable changes";
+    homepage = "https://jelmer.uk/code/silver-platter";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ lukegb ];
+    mainProgram = "svp";
+  };
+}
diff --git a/pkgs/tools/admin/aws-mfa/default.nix b/pkgs/tools/admin/aws-mfa/default.nix
deleted file mode 100644
index 69b2a5a56622..000000000000
--- a/pkgs/tools/admin/aws-mfa/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  fetchpatch,
-  setuptools,
-  boto3,
-}:
-
-buildPythonApplication rec {
-  pname = "aws-mfa";
-  version = "0.0.12";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "broamski";
-    repo = "aws-mfa";
-    rev = version;
-    hash = "sha256-XhnDri7QV8esKtx0SttWAvevE3SH2Yj2YMq/P4K6jK4=";
-  };
-
-  patches = [
-    # https://github.com/broamski/aws-mfa/pull/87
-    (fetchpatch {
-      name = "remove-duplicate-script.patch";
-      url = "https://github.com/broamski/aws-mfa/commit/0d1624022c71cb92bb4436964b87f0b2ffd677ec.patch";
-      hash = "sha256-Bv8ffPbDysz87wLg2Xip+0yxaBfbEmu+x6fSXI8BVjA=";
-    })
-  ];
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    boto3
-  ];
-
-  # package has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "awsmfa"
-  ];
-
-  meta = with lib; {
-    description = "Manage AWS MFA Security Credentials";
-    mainProgram = "aws-mfa";
-    homepage = "https://github.com/broamski/aws-mfa";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/tools/misc/mpy-utils/default.nix b/pkgs/tools/misc/mpy-utils/default.nix
deleted file mode 100644
index 03002933433a..000000000000
--- a/pkgs/tools/misc/mpy-utils/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  fusepy,
-  pyserial,
-}:
-
-buildPythonApplication rec {
-  pname = "mpy-utils";
-  version = "0.1.13";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-die8hseaidhs9X7mfFvV8C8zn0uyw08gcHNqmjl+2Z4=";
-  };
-
-  propagatedBuildInputs = [
-    fusepy
-    pyserial
-  ];
-
-  meta = with lib; {
-    description = "MicroPython development utility programs";
-    homepage = "https://github.com/nickzoic/mpy-utils";
-    license = licenses.mit;
-    maintainers = with maintainers; [ aciceri ];
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/tools/networking/networkd-notify/default.nix b/pkgs/tools/networking/networkd-notify/default.nix
deleted file mode 100644
index 316ef60a5672..000000000000
--- a/pkgs/tools/networking/networkd-notify/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  buildPythonApplication,
-  dbus-python,
-  pygobject3,
-  systemd,
-  wirelesstools,
-  wrapGAppsNoGuiHook,
-}:
-
-buildPythonApplication rec {
-  pname = "networkd-notify";
-  version = "unstable-2022-11-29";
-  # There is no setup.py, just a single Python script.
-  format = "other";
-
-  src = fetchFromGitLab {
-    owner = "wavexx";
-    repo = pname;
-    rev = "c2f3e71076a0f51c097064b1eb2505a361c7cc0e";
-    hash = "sha256-fanP1EWERT2Jy4OnMo8OMdR9flginYUgMw+XgmDve3o=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsNoGuiHook
-  ];
-
-  propagatedBuildInputs = [
-    dbus-python
-    pygobject3
-  ];
-
-  patchPhase = ''
-    sed -i \
-      -e '/^NETWORKCTL = /c\NETWORKCTL = ["${systemd}/bin/networkctl"]' \
-      -e '/^IWCONFIG = /c\IWCONFIG = ["${wirelesstools}/bin/iwconfig"]' \
-      networkd-notify
-  '';
-
-  dontBuild = true;
-
-  installPhase = ''
-    install -D networkd-notify -t "$out/bin/"
-    install -D -m0644 networkd-notify.desktop -t "$out/share/applications/"
-  '';
-
-  # Let the Python wrapper add gappsWrapperArgs, to avoid two layers of wrapping.
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  meta = with lib; {
-    description = "Desktop notification integration for systemd-networkd";
-    mainProgram = "networkd-notify";
-    homepage = "https://gitlab.com/wavexx/networkd-notify";
-    maintainers = with maintainers; [ danc86 ];
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/package-management/fusesoc/default.nix b/pkgs/tools/package-management/fusesoc/default.nix
deleted file mode 100644
index d0bc6297d8fc..000000000000
--- a/pkgs/tools/package-management/fusesoc/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  buildPythonPackage,
-  fetchPypi,
-  lib,
-  iverilog,
-  verilator,
-  gnumake,
-  edalize,
-  fastjsonschema,
-  pyparsing,
-  pyyaml,
-  simplesat,
-  ipyxact,
-  setuptools-scm,
-}:
-buildPythonPackage rec {
-  pname = "fusesoc";
-  version = "2.2.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-M36bXBgY8hR33AVDlHoH8PZJG2Bi0KOEI07IMns7R4w=";
-  };
-
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [
-    edalize
-    fastjsonschema
-    pyparsing
-    pyyaml
-    simplesat
-    ipyxact
-  ];
-
-  pythonImportsCheck = [ "fusesoc" ];
-
-  makeWrapperArgs = [
-    "--suffix PATH : ${
-      lib.makeBinPath [
-        iverilog
-        verilator
-        gnumake
-      ]
-    }"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/olofk/fusesoc";
-    description = "Package manager and build tools for HDL code";
-    maintainers = with maintainers; [ genericnerdyusername ];
-    license = licenses.bsd3;
-    mainProgram = "fusesoc";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f7d72bf5914..21cdad1be483 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1083,12 +1083,6 @@ with pkgs;
 
   mkosi-full = mkosi.override { withQemu = true; };
 
-  mpy-utils = python3Packages.callPackage ../tools/misc/mpy-utils { };
-
-  networkd-notify = python3Packages.callPackage ../tools/networking/networkd-notify {
-    systemd = pkgs.systemd;
-  };
-
   ocs-url = libsForQt5.callPackage ../tools/misc/ocs-url { };
 
   openbugs = pkgsi686Linux.callPackage ../applications/science/machine-learning/openbugs { };
@@ -1217,8 +1211,6 @@ with pkgs;
 
   forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
 
-  gita = python3Packages.callPackage ../applications/version-management/gita { };
-
   github-cli = gh;
 
   git-annex-metadata-gui =
@@ -1236,10 +1228,6 @@ with pkgs;
       ;
   };
 
-  git-annex-remote-googledrive =
-    python3Packages.callPackage ../applications/version-management/git-annex-remote-googledrive
-      { };
-
   git-credential-manager = callPackage ../applications/version-management/git-credential-manager { };
 
   gitRepo = git-repo;
@@ -1255,14 +1243,8 @@ with pkgs;
       ;
   };
 
-  pass-git-helper =
-    python3Packages.callPackage ../applications/version-management/pass-git-helper
-      { };
-
   qgit = qt6Packages.callPackage ../applications/version-management/qgit { };
 
-  silver-platter = python3Packages.callPackage ../applications/version-management/silver-platter { };
-
   svn-all-fast-export =
     libsForQt5.callPackage ../applications/version-management/svn-all-fast-export
       { };
@@ -1324,8 +1306,6 @@ with pkgs;
 
   firebird-emu = libsForQt5.callPackage ../applications/emulators/firebird-emu { };
 
-  fusesoc = python3Packages.callPackage ../tools/package-management/fusesoc { };
-
   gcdemu = callPackage ../applications/emulators/cdemu/gui.nix { };
 
   gensgs = pkgsi686Linux.callPackage ../applications/emulators/gens-gs { };
@@ -1547,8 +1527,6 @@ with pkgs;
 
   autoflake = with python3.pkgs; toPythonApplication autoflake;
 
-  aws-mfa = python3Packages.callPackage ../tools/admin/aws-mfa { };
-
   azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;
 
   # Derivation's result is not used by nixpkgs. Useful for validation for
