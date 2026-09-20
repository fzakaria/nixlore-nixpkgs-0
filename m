From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] pass: move to by-name
Date: Sun, 20 Sep 2026 18:10:50 +0000
Message-ID: <565300.patch.a55fb152cab0@nixpkgs.nixlore.dev>
In-Reply-To: <565300@nixpkgs.nixlore.dev>
References: <565300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565300/commits/a55fb152cab05216482ecbf97e369c6899215f5a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pa/pass/extension-dir.patch      |  32 +++
 .../0001-Set-base-to-an-empty-value.patch     |  43 ++++
 .../audit/0002-Fix-audit.bash-setup.patch     |  28 +++
 .../pa/pass/extensions/audit/default.nix      |  76 ++++++
 pkgs/by-name/pa/pass/extensions/checkup.nix   |  51 ++++
 pkgs/by-name/pa/pass/extensions/default.nix   |  16 ++
 pkgs/by-name/pa/pass/extensions/file.nix      |  27 +++
 pkgs/by-name/pa/pass/extensions/genphrase.nix |  39 ++++
 pkgs/by-name/pa/pass/extensions/import.nix    |  67 ++++++
 pkgs/by-name/pa/pass/extensions/otp.nix       |  43 ++++
 pkgs/by-name/pa/pass/extensions/tomb.nix      |  40 ++++
 pkgs/by-name/pa/pass/extensions/update.nix    |  37 +++
 pkgs/by-name/pa/pass/no-darwin-getopt.patch   |  11 +
 pkgs/by-name/pa/pass/package.nix              | 217 ++++++++++++++++++
 .../set-correct-program-name-for-sleep.patch  |  50 ++++
 pkgs/tools/security/pass/default.nix          | 217 ------------------
 pkgs/tools/security/pass/extension-dir.patch  |  32 ---
 .../0001-Set-base-to-an-empty-value.patch     |  43 ----
 .../audit/0002-Fix-audit.bash-setup.patch     |  28 ---
 .../pass/extensions/audit/default.nix         |  76 ------
 .../security/pass/extensions/checkup.nix      |  51 ----
 .../security/pass/extensions/default.nix      |  16 --
 pkgs/tools/security/pass/extensions/file.nix  |  27 ---
 .../security/pass/extensions/genphrase.nix    |  39 ----
 .../tools/security/pass/extensions/import.nix |  67 ------
 pkgs/tools/security/pass/extensions/otp.nix   |  43 ----
 pkgs/tools/security/pass/extensions/tomb.nix  |  40 ----
 .../tools/security/pass/extensions/update.nix |  37 ---
 .../security/pass/no-darwin-getopt.patch      |  11 -
 .../set-correct-program-name-for-sleep.patch  |  50 ----
 pkgs/top-level/all-packages.nix               |   2 -
 31 files changed, 777 insertions(+), 779 deletions(-)
 create mode 100644 pkgs/by-name/pa/pass/extension-dir.patch
 create mode 100644 pkgs/by-name/pa/pass/extensions/audit/0001-Set-base-to-an-empty-value.patch
 create mode 100644 pkgs/by-name/pa/pass/extensions/audit/0002-Fix-audit.bash-setup.patch
 create mode 100644 pkgs/by-name/pa/pass/extensions/audit/default.nix
 create mode 100644 pkgs/by-name/pa/pass/extensions/checkup.nix
 create mode 100644 pkgs/by-name/pa/pass/extensions/default.nix
 create mode 100644 pkgs/by-name/pa/pass/extensions/file.nix
 create mode 100644 pkgs/by-name/pa/pass/extensions/genphrase.nix
 create mode 100644 pkgs/by-name/pa/pass/extensions/import.nix
 create mode 100644 pkgs/by-name/pa/pass/extensions/otp.nix
 create mode 100644 pkgs/by-name/pa/pass/extensions/tomb.nix
 create mode 100644 pkgs/by-name/pa/pass/extensions/update.nix
 create mode 100644 pkgs/by-name/pa/pass/no-darwin-getopt.patch
 create mode 100644 pkgs/by-name/pa/pass/package.nix
 create mode 100644 pkgs/by-name/pa/pass/set-correct-program-name-for-sleep.patch
 delete mode 100644 pkgs/tools/security/pass/default.nix
 delete mode 100644 pkgs/tools/security/pass/extension-dir.patch
 delete mode 100644 pkgs/tools/security/pass/extensions/audit/0001-Set-base-to-an-empty-value.patch
 delete mode 100644 pkgs/tools/security/pass/extensions/audit/0002-Fix-audit.bash-setup.patch
 delete mode 100644 pkgs/tools/security/pass/extensions/audit/default.nix
 delete mode 100644 pkgs/tools/security/pass/extensions/checkup.nix
 delete mode 100644 pkgs/tools/security/pass/extensions/default.nix
 delete mode 100644 pkgs/tools/security/pass/extensions/file.nix
 delete mode 100644 pkgs/tools/security/pass/extensions/genphrase.nix
 delete mode 100644 pkgs/tools/security/pass/extensions/import.nix
 delete mode 100644 pkgs/tools/security/pass/extensions/otp.nix
 delete mode 100644 pkgs/tools/security/pass/extensions/tomb.nix
 delete mode 100644 pkgs/tools/security/pass/extensions/update.nix
 delete mode 100644 pkgs/tools/security/pass/no-darwin-getopt.patch
 delete mode 100644 pkgs/tools/security/pass/set-correct-program-name-for-sleep.patch

diff --git a/pkgs/by-name/pa/pass/extension-dir.patch b/pkgs/by-name/pa/pass/extension-dir.patch
new file mode 100644
index 000000000000..028da31c4617
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extension-dir.patch
@@ -0,0 +1,32 @@
+diff --git a/Makefile b/Makefile
+index eac2291..1b1df0a 100644
+--- a/Makefile
++++ b/Makefile
+@@ -46,12 +46,12 @@ install: install-common
+ 	@install -v -d "$(DESTDIR)$(LIBDIR)/password-store" && install -m 0644 -v "$(PLATFORMFILE)" "$(DESTDIR)$(LIBDIR)/password-store/platform.sh"
+ 	@install -v -d "$(DESTDIR)$(LIBDIR)/password-store/extensions"
+ 	@install -v -d "$(DESTDIR)$(BINDIR)/"
+-	@trap 'rm -f src/.pass' EXIT; sed 's:.*PLATFORM_FUNCTION_FILE.*:source "$(LIBDIR)/password-store/platform.sh":;s:^SYSTEM_EXTENSION_DIR=.*:SYSTEM_EXTENSION_DIR="$(LIBDIR)/password-store/extensions":' src/password-store.sh > src/.pass && \
++	@trap 'rm -f src/.pass' EXIT; sed 's:.*PLATFORM_FUNCTION_FILE.*:source "$(LIBDIR)/password-store/platform.sh":;' src/password-store.sh > src/.pass && \
+ 	install -v -d "$(DESTDIR)$(BINDIR)/" && install -m 0755 -v src/.pass "$(DESTDIR)$(BINDIR)/pass"
+ else
+ install: install-common
+ 	@install -v -d "$(DESTDIR)$(LIBDIR)/password-store/extensions"
+-	@trap 'rm -f src/.pass' EXIT; sed '/PLATFORM_FUNCTION_FILE/d;s:^SYSTEM_EXTENSION_DIR=.*:SYSTEM_EXTENSION_DIR="$(LIBDIR)/password-store/extensions":' src/password-store.sh > src/.pass && \
++	@trap 'rm -f src/.pass' EXIT; sed '/PLATFORM_FUNCTION_FILE/d;' src/password-store.sh > src/.pass && \
+ 	install -v -d "$(DESTDIR)$(BINDIR)/" && install -m 0755 -v src/.pass "$(DESTDIR)$(BINDIR)/pass"
+ endif
+ 
+diff --git a/src/password-store.sh b/src/password-store.sh
+index 68551a4..2f3b5b7 100755
+--- a/src/password-store.sh
++++ b/src/password-store.sh
+@@ -656,7 +656,7 @@ cmd_extension_or_show() {
+ 	fi
+ }
+ 
+-SYSTEM_EXTENSION_DIR=""
++SYSTEM_EXTENSION_DIR="${SYSTEM_EXTENSION_DIR:-@out@/lib/password-store/extensions}"
+ cmd_extension() {
+ 	check_sneaky_paths "$1"
+ 	local user_extension system_extension extension
diff --git a/pkgs/by-name/pa/pass/extensions/audit/0001-Set-base-to-an-empty-value.patch b/pkgs/by-name/pa/pass/extensions/audit/0001-Set-base-to-an-empty-value.patch
new file mode 100644
index 000000000000..ce6849d677f8
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extensions/audit/0001-Set-base-to-an-empty-value.patch
@@ -0,0 +1,43 @@
+From a2d5d973f53efb11bdcaecbd0099df9714bc287f Mon Sep 17 00:00:00 2001
+From: Maximilian Bosch <maximilian@mbosch.me>
+Date: Tue, 8 Feb 2022 19:35:35 +0100
+Subject: [PATCH] Set `base` to an empty value
+
+`DESTDIR` ensures that everything lands in the correct location (i.e.
+the target store-path on Nix), within this path, everything should be
+moved into `/lib` and `/share`.
+---
+ setup.py | 17 ++---------------
+ 1 file changed, 2 insertions(+), 15 deletions(-)
+
+diff --git a/setup.py b/setup.py
+index 1f0a58b..f7baa41 100644
+--- a/setup.py
++++ b/setup.py
+@@ -8,21 +8,8 @@ from pathlib import Path
+ 
+ from setuptools import setup
+ 
+-share = Path(sys.prefix, 'share')
+-base = '/usr'
+-if os.uname().sysname == 'Darwin':
+-    base = '/usr/local'
+-lib = Path(base, 'lib', 'password-store', 'extensions')
+-
+-if '--user' in sys.argv:
+-    if 'PASSWORD_STORE_EXTENSIONS_DIR' in os.environ:
+-        lib = Path(os.environ['PASSWORD_STORE_EXTENSIONS_DIR'])
+-    else:
+-        lib = Path.home() / '.password-store' / '.extensions'
+-    if 'XDG_DATA_HOME' in os.environ:
+-        share = Path(os.environ['XDG_DATA_HOME'])
+-    else:
+-        share = Path.home() / '.local' / 'share'
++share = Path('share')
++lib = Path('lib', 'password-store', 'extensions')
+ 
+ setup(
+     data_files=[
+-- 
+2.33.1
+
diff --git a/pkgs/by-name/pa/pass/extensions/audit/0002-Fix-audit.bash-setup.patch b/pkgs/by-name/pa/pass/extensions/audit/0002-Fix-audit.bash-setup.patch
new file mode 100644
index 000000000000..5703f3c1f652
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extensions/audit/0002-Fix-audit.bash-setup.patch
@@ -0,0 +1,28 @@
+From 8f76b32946430737f97f2702afd828b09536afd2 Mon Sep 17 00:00:00 2001
+From: Maximilian Bosch <maximilian@mbosch.me>
+Date: Sun, 15 Mar 2020 20:10:11 +0100
+Subject: [PATCH 2/2] Fix audit.bash setup
+
+This sets PASSWORD_STORE_DIR (needed by the python-code) to
+PASSWORD_STORE_DIR and properly falls back to `~/.password-store` if
+it's not set.
+---
+ audit.bash | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/audit.bash b/audit.bash
+index 7a973dc..c40ff76 100755
+--- a/audit.bash
++++ b/audit.bash
+@@ -17,7 +17,7 @@
+ #
+ 
+ cmd_audit() {
+-	export PASSWORD_STORE_DIR=$PREFIX GIT_DIR PASSWORD_STORE_GPG_OPTS
++	export PASSWORD_STORE_DIR=${PASSWORD_STORE_DIR:-$HOME/.password-store} GIT_DIR PASSWORD_STORE_GPG_OPTS
+ 	export X_SELECTION CLIP_TIME PASSWORD_STORE_UMASK GENERATED_LENGTH
+ 	export CHARACTER_SET CHARACTER_SET_NO_SYMBOLS EXTENSIONS PASSWORD_STORE_KEY
+ 	export PASSWORD_STORE_ENABLE_EXTENSIONS PASSWORD_STORE_SIGNING_KEY
+-- 
+2.25.0
+
diff --git a/pkgs/by-name/pa/pass/extensions/audit/default.nix b/pkgs/by-name/pa/pass/extensions/audit/default.nix
new file mode 100644
index 000000000000..84cc5b65aeb1
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extensions/audit/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  pass,
+  fetchFromGitHub,
+  python3,
+  gnupg,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "pass-audit";
+  version = "1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "roddhjav";
+    repo = "pass-audit";
+    rev = "v${version}";
+    hash = "sha256-xigP8LxRXITLF3X21zhWx6ooFNSTKGv46yFSt1dd4vs=";
+  };
+
+  patches = [
+    ./0001-Set-base-to-an-empty-value.patch
+    ./0002-Fix-audit.bash-setup.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace audit.bash \
+      --replace-fail python3 "${lib.getExe python3}"
+    rm Makefile
+    patchShebangs audit.bash
+  '';
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  build-system = with python3.pkgs; [ setuptools ];
+  dependencies = with python3.pkgs; [
+    requests
+    setuptools
+    zxcvbn
+  ];
+
+  # Tests freeze on darwin with: pass-audit-1.1 (checkPhase): EOFError
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  nativeCheckInputs = [
+    python3.pkgs.green
+    pass
+    gnupg
+  ];
+  checkPhase = ''
+    python3 -m green -q
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib/password-store/extensions
+    install -m777 audit.bash $out/lib/password-store/extensions/audit.bash
+    cp -r share $out/
+    buildPythonPath "$out $dependencies"
+    wrapProgram $out/lib/password-store/extensions/audit.bash \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --run "export COMMAND"
+  '';
+
+  pythonImportsCheck = [ "pass_audit" ];
+
+  meta = {
+    description = "Pass extension for auditing your password repository";
+    homepage = "https://github.com/roddhjav/pass-audit";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ma27 ];
+  };
+}
diff --git a/pkgs/by-name/pa/pass/extensions/checkup.nix b/pkgs/by-name/pa/pass/extensions/checkup.nix
new file mode 100644
index 000000000000..689525089b89
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extensions/checkup.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  curl,
+  findutils,
+  gnugrep,
+  gnused,
+  shellcheck,
+}:
+
+let
+  pname = "pass-checkup";
+  version = "0.2.2";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "etu";
+    repo = pname;
+    rev = version;
+    sha256 = "1p65yxr00k35g4bnagszp8i03pmhnrcmipgrdsawps2ba8faqp6r";
+  };
+
+  nativeBuildInputs = [ shellcheck ];
+
+  postPatch = ''
+    substituteInPlace checkup.bash \
+      --replace curl ${curl}/bin/curl \
+      --replace find ${findutils}/bin/find \
+      --replace grep ${gnugrep}/bin/grep \
+      --replace sed ${gnused}/bin/sed
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m755 checkup.bash $out/lib/password-store/extensions/checkup.bash
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Pass extension to check against the Have I been pwned API to see if your passwords are publicly leaked or not";
+    homepage = "https://github.com/etu/pass-checkup";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ etu ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/pa/pass/extensions/default.nix b/pkgs/by-name/pa/pass/extensions/default.nix
new file mode 100644
index 000000000000..63eb93a890fc
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extensions/default.nix
@@ -0,0 +1,16 @@
+{ pkgs, ... }:
+
+let
+  inherit (pkgs) callPackage;
+in
+
+{
+  pass-audit = callPackage ./audit { };
+  pass-checkup = callPackage ./checkup.nix { };
+  pass-import = callPackage ./import.nix { };
+  pass-otp = callPackage ./otp.nix { };
+  pass-tomb = callPackage ./tomb.nix { };
+  pass-update = callPackage ./update.nix { };
+  pass-genphrase = callPackage ./genphrase.nix { };
+  pass-file = callPackage ./file.nix { };
+}
diff --git a/pkgs/by-name/pa/pass/extensions/file.nix b/pkgs/by-name/pa/pass/extensions/file.nix
new file mode 100644
index 000000000000..1fbb73888069
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extensions/file.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pass-file";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "dvogt23";
+    repo = "pass-file";
+    tag = finalAttrs.version;
+    hash = "sha256-18KvmcfLwelyk9RV/IMaj6O/nkQEQz84eUEB/mRaKE4=";
+  };
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "Pass extension that allows to add files to password-store";
+    homepage = "https://github.com/dvogt23/pass-file";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ taranarmo ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/pa/pass/extensions/genphrase.nix b/pkgs/by-name/pa/pass/extensions/genphrase.nix
new file mode 100644
index 000000000000..460ef0c7b03e
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extensions/genphrase.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pass-genphrase";
+  version = "0.3";
+
+  src = fetchFromGitHub {
+    owner = "congma";
+    repo = "pass-genphrase";
+    rev = version;
+    sha256 = "01dff2jlp111y7vlmp1wbgijzphhlzc19m02fs8nzmn5vxyffanx";
+  };
+
+  dontBuild = true;
+
+  buildInputs = [ python3 ];
+
+  installTargets = [ "globalinstall" ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  postFixup = ''
+    substituteInPlace $out/lib/password-store/extensions/genphrase.bash \
+      --replace '$EXTENSIONS' "$out/lib/password-store/extensions/"
+  '';
+
+  meta = {
+    description = "Pass extension that generates memorable passwords";
+    homepage = "https://github.com/congma/pass-genphrase";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ seqizz ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/pa/pass/extensions/import.nix b/pkgs/by-name/pa/pass/extensions/import.nix
new file mode 100644
index 000000000000..8c41116bb333
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extensions/import.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchurl,
+  python3Packages,
+  gnupg,
+  pass,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pass-import";
+  version = "3.5";
+  format = "setuptools";
+
+  src = fetchurl {
+    url = "https://github.com/roddhjav/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
+    hash = "sha256-+wrff3OxPkAGu1Mn4Kl0KN4FmvIAb+MnaERcD5ScDNc=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    cryptography
+    defusedxml
+    jsonpath-ng
+    pyaml
+    pykeepass
+    python-magic # similar API to "file-magic", but already in nixpkgs.
+    requests
+    secretstorage
+    zxcvbn
+  ];
+
+  nativeCheckInputs = [
+    gnupg
+    pass
+    python3Packages.pytestCheckHook
+  ];
+
+  disabledTests = [
+    "test_import_gnome_keyring" # requires dbus, which pytest doesn't support
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib/password-store/extensions
+    cp import.bash $out/lib/password-store/extensions/import.bash
+    wrapProgram $out/lib/password-store/extensions/import.bash \
+      --prefix PATH : "${python3Packages.python.withPackages (_: propagatedBuildInputs)}/bin" \
+      --prefix PYTHONPATH : "$out/${python3Packages.python.sitePackages}" \
+      --run "export PREFIX"
+    cp -r share $out/
+  '';
+
+  postCheck = ''
+    $out/bin/pimport --list-exporters --list-importers
+  '';
+
+  meta = {
+    description = "Pass extension for importing data from existing password managers";
+    mainProgram = "pimport";
+    homepage = "https://github.com/roddhjav/pass-import";
+    changelog = "https://github.com/roddhjav/pass-import/blob/v${version}/CHANGELOG.rst";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      fpletz
+      tadfisher
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/pa/pass/extensions/otp.nix b/pkgs/by-name/pa/pass/extensions/otp.nix
new file mode 100644
index 000000000000..783334b412bd
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extensions/otp.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  oath-toolkit,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pass-otp";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "tadfisher";
+    repo = "pass-otp";
+    rev = "v${version}";
+    sha256 = "0cpqrf3939hcvwg7sd8055ghc8x964ilimlri16czzx188a9jx9v";
+  };
+
+  buildInputs = [ oath-toolkit ];
+
+  dontBuild = true;
+
+  patchPhase = ''
+    sed -i -e 's|OATH=\$(which oathtool)|OATH=${oath-toolkit}/bin/oathtool|' otp.bash
+  '';
+
+  installFlags = [
+    "PREFIX=$(out)"
+    "BASHCOMPDIR=$(out)/share/bash-completion/completions"
+  ];
+
+  meta = {
+    description = "Pass extension for managing one-time-password (OTP) tokens";
+    homepage = "https://github.com/tadfisher/pass-otp";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      jwiegley
+      tadfisher
+      toonn
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/pa/pass/extensions/tomb.nix b/pkgs/by-name/pa/pass/extensions/tomb.nix
new file mode 100644
index 000000000000..2a8c62757e7a
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extensions/tomb.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  tomb,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pass-tomb";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "roddhjav";
+    repo = "pass-tomb";
+    rev = "v${version}";
+    sha256 = "sha256-kbbMHmYmeyt7HM8YiNhknePm1vUaXWWXPWePKGpbU+o=";
+  };
+
+  buildInputs = [ tomb ];
+
+  dontBuild = true;
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  postFixup = ''
+    substituteInPlace $out/lib/password-store/extensions/tomb.bash \
+      --replace 'TOMB="''${PASSWORD_STORE_TOMB:-tomb}"' 'TOMB="''${PASSWORD_STORE_TOMB:-${tomb}/bin/tomb}"'
+  '';
+
+  meta = {
+    description = "Pass extension that keeps the password store encrypted inside a tomb";
+    homepage = "https://github.com/roddhjav/pass-tomb";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      fpletz
+      tadfisher
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/pa/pass/extensions/update.nix b/pkgs/by-name/pa/pass/extensions/update.nix
new file mode 100644
index 000000000000..af8725c70f10
--- /dev/null
+++ b/pkgs/by-name/pa/pass/extensions/update.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pass-update";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "roddhjav";
+    repo = "pass-update";
+    rev = "v${version}";
+    sha256 = "sha256-NFdPnGMs8myiHufeHAQUNDUuvDzYeoWYZllI9+4HL+s=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "BASHCOMPDIR ?= /etc/bash_completion.d" "BASHCOMPDIR ?= $out/share/bash-completion/completions"
+  '';
+
+  dontBuild = true;
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "Pass extension that provides an easy flow for updating passwords";
+    homepage = "https://github.com/roddhjav/pass-update";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      fpletz
+      tadfisher
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/pa/pass/no-darwin-getopt.patch b/pkgs/by-name/pa/pass/no-darwin-getopt.patch
new file mode 100644
index 000000000000..7e8b66dd7f1a
--- /dev/null
+++ b/pkgs/by-name/pa/pass/no-darwin-getopt.patch
@@ -0,0 +1,11 @@
+diff --git a/src/platform/darwin.sh b/src/platform/darwin.sh
+index f6cc471..e2e8bba 100644
+--- a/src/platform/darwin.sh
++++ b/src/platform/darwin.sh
+@@ -39,6 +39,5 @@ qrcode() {
+ 	fi
+ }
+ 
+-GETOPT="$({ test -x /usr/local/opt/gnu-getopt/bin/getopt && echo /usr/local/opt/gnu-getopt; } || brew --prefix gnu-getopt 2>/dev/null || { which port &>/dev/null && echo /opt/local; } || echo /usr/local)/bin/getopt"
+ SHRED="srm -f -z"
+ BASE64="openssl base64"
diff --git a/pkgs/by-name/pa/pass/package.nix b/pkgs/by-name/pa/pass/package.nix
new file mode 100644
index 000000000000..9efc93c89390
--- /dev/null
+++ b/pkgs/by-name/pa/pass/package.nix
@@ -0,0 +1,217 @@
+{
+  stdenv,
+  lib,
+  pkgs,
+  fetchurl,
+  bash,
+  buildEnv,
+  coreutils,
+  findutils,
+  gnugrep,
+  gnused,
+  getopt,
+  git,
+  tree,
+  gnupg,
+  openssl,
+  which,
+  openssh,
+  procps,
+  qrencode,
+  makeWrapper,
+  pass,
+
+  xclip ? null,
+  xdotool ? null,
+  dmenu ? null,
+  x11Support ? !stdenv.hostPlatform.isDarwin,
+  dmenuSupport ? (x11Support || waylandSupport),
+  waylandSupport ? false,
+  wl-clipboard ? null,
+  ydotool ? null,
+  dmenu-wayland ? null,
+
+  # For backwards-compatibility
+  tombPluginSupport ? false,
+}:
+
+assert x11Support -> xclip != null;
+assert waylandSupport -> wl-clipboard != null;
+
+assert dmenuSupport -> x11Support || waylandSupport;
+assert dmenuSupport && x11Support -> dmenu != null && xdotool != null;
+assert dmenuSupport && waylandSupport -> dmenu-wayland != null && ydotool != null;
+
+let
+  passExtensions = import ./extensions { inherit pkgs; };
+
+  env =
+    extensions:
+    let
+      selected = [
+        pass
+      ]
+      ++ extensions passExtensions
+      ++ lib.optional tombPluginSupport passExtensions.tomb;
+    in
+    buildEnv {
+      name = "pass-env";
+      paths = selected;
+      nativeBuildInputs = [ makeWrapper ];
+      buildInputs = lib.concatMap (x: x.buildInputs) selected;
+
+      postBuild = ''
+        files=$(find $out/bin/ -type f -exec readlink -f {} \;)
+        if [ -L $out/bin ]; then
+          rm $out/bin
+          mkdir $out/bin
+        fi
+
+        for i in $files; do
+          if ! [ "$(readlink -f "$out/bin/$(basename $i)")" = "$i" ]; then
+            ln -sf $i $out/bin/$(basename $i)
+          fi
+        done
+
+        wrapProgram $out/bin/pass \
+          --set SYSTEM_EXTENSION_DIR "$out/lib/password-store/extensions"
+      '';
+      meta.mainProgram = "pass";
+    };
+in
+
+stdenv.mkDerivation rec {
+  version = "1.7.4";
+  pname = "password-store";
+
+  src = fetchurl {
+    url = "https://git.zx2c4.com/password-store/snapshot/${pname}-${version}.tar.xz";
+    sha256 = "1h4k6w7g8pr169p5w9n6mkdhxl3pw51zphx7www6pvgjb7vgmafg";
+  };
+
+  patches = [
+    ./set-correct-program-name-for-sleep.patch
+    ./extension-dir.patch
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin ./no-darwin-getopt.patch;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ bash ];
+
+  installFlags = [
+    "PREFIX=$(out)"
+    "WITH_ALLCOMP=yes"
+  ];
+
+  postInstall = lib.optionalString dmenuSupport ''
+    cp "contrib/dmenu/passmenu" "$out/bin/"
+  '';
+
+  wrapperPathPrefix = lib.makeBinPath (
+    [
+      coreutils
+      findutils
+      getopt
+      gnugrep
+      gnused
+      tree
+      which
+      openssh
+      procps
+      qrencode
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin openssl
+    ++ lib.optional x11Support xclip
+    ++ lib.optional waylandSupport wl-clipboard
+    ++ lib.optionals (waylandSupport && dmenuSupport) [
+      ydotool
+      dmenu-wayland
+    ]
+    ++ lib.optionals (x11Support && dmenuSupport) [
+      xdotool
+      dmenu
+    ]
+  );
+
+  wrapperPathSuffix = lib.makeBinPath [
+    git
+    gnupg
+  ];
+
+  postFixup = ''
+    # Fix program name in --help
+    substituteInPlace $out/bin/pass \
+      --replace 'PROGRAM="''${0##*/}"' "PROGRAM=pass"
+
+    # Ensure all dependencies are in PATH
+    wrapProgram $out/bin/pass \
+      --prefix PATH : "${wrapperPathPrefix}" \
+      --suffix PATH : "${wrapperPathSuffix}"
+  ''
+  + lib.optionalString dmenuSupport ''
+    # We just wrap passmenu with the same PATH as pass. It doesn't
+    # need all the tools in there but it doesn't hurt either.
+    wrapProgram $out/bin/passmenu \
+      --prefix PATH : "$out/bin:${wrapperPathPrefix}" \
+      --suffix PATH : "${wrapperPathSuffix}"
+  '';
+
+  # Turn "check" into "installcheck", since we want to test our pass,
+  # not the one before the fixup.
+  postPatch = ''
+    patchShebangs tests
+
+    substituteInPlace src/password-store.sh \
+      --replace "@out@" "$out"
+
+    # the turning
+    sed -i -e 's@^PASS=.*''$@PASS=$out/bin/pass@' \
+           -e 's@^GPGS=.*''$@GPG=${gnupg}/bin/gpg2@' \
+           -e '/which gpg/ d' \
+      tests/setup.sh
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # 'pass edit' uses hdid, which is not available from the sandbox.
+    rm -f tests/t0200-edit-tests.sh
+    rm -f tests/t0010-generate-tests.sh
+    rm -f tests/t0020-show-tests.sh
+    rm -f tests/t0050-mv-tests.sh
+    rm -f tests/t0100-insert-tests.sh
+    rm -f tests/t0300-reencryption.sh
+    rm -f tests/t0400-grep.sh
+  '';
+
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ git ];
+  installCheckTarget = "test";
+
+  passthru = {
+    extensions = passExtensions;
+    withExtensions = env;
+  };
+
+  meta = {
+    description = "Stores, retrieves, generates, and synchronizes passwords securely";
+    homepage = "https://www.passwordstore.org/";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "pass";
+    maintainers = with lib.maintainers; [
+      fpletz
+      tadfisher
+      globin
+      ryan4yin
+    ];
+    platforms = lib.platforms.unix;
+
+    longDescription = ''
+      pass is a very simple password store that keeps passwords inside gpg2
+      encrypted files inside a simple directory tree residing at
+      ~/.password-store. The pass utility provides a series of commands for
+      manipulating the password store, allowing the user to add, remove, edit,
+      synchronize, generate, and manipulate passwords.
+    '';
+  };
+}
diff --git a/pkgs/by-name/pa/pass/set-correct-program-name-for-sleep.patch b/pkgs/by-name/pa/pass/set-correct-program-name-for-sleep.patch
new file mode 100644
index 000000000000..a71a279c1ef7
--- /dev/null
+++ b/pkgs/by-name/pa/pass/set-correct-program-name-for-sleep.patch
@@ -0,0 +1,50 @@
+From d11261c2ad184daf6e9edd777bc8a3372c277b4b Mon Sep 17 00:00:00 2001
+From: Johannes Frankenau <johannes@frankenau.net>
+Date: Fri, 10 Aug 2018 09:49:57 +0200
+Subject: [PATCH] Patch the clip() function to work even when using
+ single-binary coreutils
+
+---
+ src/platform/cygwin.sh | 4 ++--
+ src/platform/darwin.sh | 4 ++--
+ 3 files changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/src/platform/cygwin.sh b/src/platform/cygwin.sh
+index 5a8d5ea..423e0ce 100644
+--- a/src/platform/cygwin.sh
++++ b/src/platform/cygwin.sh
+@@ -3,11 +3,11 @@
+ 
+ clip() {
+ 	local sleep_argv0="password store sleep on display $DISPLAY"
+-	pkill -f "^$sleep_argv0" 2>/dev/null && sleep 0.5
++	pkill -P $(pgrep -f "^$sleep_argv0") 2>/dev/null && sleep 0.5
+ 	local before="$($BASE64 < /dev/clipboard)"
+ 	echo -n "$1" > /dev/clipboard
+ 	(
+-		( exec -a "$sleep_argv0" sleep "$CLIP_TIME" )
++		( exec -a "$sleep_argv0" bash <(echo sleep "$CLIP_TIME") )
+ 		local now="$($BASE64 < /dev/clipboard)"
+ 		[[ $now != $(echo -n "$1" | $BASE64) ]] && before="$now"
+ 		echo "$before" | $BASE64 -d > /dev/clipboard
+diff --git a/src/platform/darwin.sh b/src/platform/darwin.sh
+index 342ecce..9e12837 100644
+--- a/src/platform/darwin.sh
++++ b/src/platform/darwin.sh
+@@ -3,11 +3,11 @@
+ 
+ clip() {
+ 	local sleep_argv0="password store sleep for user $(id -u)"
+-	pkill -f "^$sleep_argv0" 2>/dev/null && sleep 0.5
++	pkill -P $(pgrep -f "^$sleep_argv0") 2>/dev/null && sleep 0.5
+ 	local before="$(pbpaste | $BASE64)"
+ 	echo -n "$1" | pbcopy
+ 	(
+-		( exec -a "$sleep_argv0" sleep "$CLIP_TIME" )
++		( exec -a "$sleep_argv0" bash <(echo sleep "$CLIP_TIME") )
+ 		local now="$(pbpaste | $BASE64)"
+ 		[[ $now != $(echo -n "$1" | $BASE64) ]] && before="$now"
+ 		echo "$before" | $BASE64 -d | pbcopy
+-- 
+2.16.4
+
diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
deleted file mode 100644
index 9efc93c89390..000000000000
--- a/pkgs/tools/security/pass/default.nix
+++ /dev/null
@@ -1,217 +0,0 @@
-{
-  stdenv,
-  lib,
-  pkgs,
-  fetchurl,
-  bash,
-  buildEnv,
-  coreutils,
-  findutils,
-  gnugrep,
-  gnused,
-  getopt,
-  git,
-  tree,
-  gnupg,
-  openssl,
-  which,
-  openssh,
-  procps,
-  qrencode,
-  makeWrapper,
-  pass,
-
-  xclip ? null,
-  xdotool ? null,
-  dmenu ? null,
-  x11Support ? !stdenv.hostPlatform.isDarwin,
-  dmenuSupport ? (x11Support || waylandSupport),
-  waylandSupport ? false,
-  wl-clipboard ? null,
-  ydotool ? null,
-  dmenu-wayland ? null,
-
-  # For backwards-compatibility
-  tombPluginSupport ? false,
-}:
-
-assert x11Support -> xclip != null;
-assert waylandSupport -> wl-clipboard != null;
-
-assert dmenuSupport -> x11Support || waylandSupport;
-assert dmenuSupport && x11Support -> dmenu != null && xdotool != null;
-assert dmenuSupport && waylandSupport -> dmenu-wayland != null && ydotool != null;
-
-let
-  passExtensions = import ./extensions { inherit pkgs; };
-
-  env =
-    extensions:
-    let
-      selected = [
-        pass
-      ]
-      ++ extensions passExtensions
-      ++ lib.optional tombPluginSupport passExtensions.tomb;
-    in
-    buildEnv {
-      name = "pass-env";
-      paths = selected;
-      nativeBuildInputs = [ makeWrapper ];
-      buildInputs = lib.concatMap (x: x.buildInputs) selected;
-
-      postBuild = ''
-        files=$(find $out/bin/ -type f -exec readlink -f {} \;)
-        if [ -L $out/bin ]; then
-          rm $out/bin
-          mkdir $out/bin
-        fi
-
-        for i in $files; do
-          if ! [ "$(readlink -f "$out/bin/$(basename $i)")" = "$i" ]; then
-            ln -sf $i $out/bin/$(basename $i)
-          fi
-        done
-
-        wrapProgram $out/bin/pass \
-          --set SYSTEM_EXTENSION_DIR "$out/lib/password-store/extensions"
-      '';
-      meta.mainProgram = "pass";
-    };
-in
-
-stdenv.mkDerivation rec {
-  version = "1.7.4";
-  pname = "password-store";
-
-  src = fetchurl {
-    url = "https://git.zx2c4.com/password-store/snapshot/${pname}-${version}.tar.xz";
-    sha256 = "1h4k6w7g8pr169p5w9n6mkdhxl3pw51zphx7www6pvgjb7vgmafg";
-  };
-
-  patches = [
-    ./set-correct-program-name-for-sleep.patch
-    ./extension-dir.patch
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin ./no-darwin-getopt.patch;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [ bash ];
-
-  installFlags = [
-    "PREFIX=$(out)"
-    "WITH_ALLCOMP=yes"
-  ];
-
-  postInstall = lib.optionalString dmenuSupport ''
-    cp "contrib/dmenu/passmenu" "$out/bin/"
-  '';
-
-  wrapperPathPrefix = lib.makeBinPath (
-    [
-      coreutils
-      findutils
-      getopt
-      gnugrep
-      gnused
-      tree
-      which
-      openssh
-      procps
-      qrencode
-    ]
-    ++ lib.optional stdenv.hostPlatform.isDarwin openssl
-    ++ lib.optional x11Support xclip
-    ++ lib.optional waylandSupport wl-clipboard
-    ++ lib.optionals (waylandSupport && dmenuSupport) [
-      ydotool
-      dmenu-wayland
-    ]
-    ++ lib.optionals (x11Support && dmenuSupport) [
-      xdotool
-      dmenu
-    ]
-  );
-
-  wrapperPathSuffix = lib.makeBinPath [
-    git
-    gnupg
-  ];
-
-  postFixup = ''
-    # Fix program name in --help
-    substituteInPlace $out/bin/pass \
-      --replace 'PROGRAM="''${0##*/}"' "PROGRAM=pass"
-
-    # Ensure all dependencies are in PATH
-    wrapProgram $out/bin/pass \
-      --prefix PATH : "${wrapperPathPrefix}" \
-      --suffix PATH : "${wrapperPathSuffix}"
-  ''
-  + lib.optionalString dmenuSupport ''
-    # We just wrap passmenu with the same PATH as pass. It doesn't
-    # need all the tools in there but it doesn't hurt either.
-    wrapProgram $out/bin/passmenu \
-      --prefix PATH : "$out/bin:${wrapperPathPrefix}" \
-      --suffix PATH : "${wrapperPathSuffix}"
-  '';
-
-  # Turn "check" into "installcheck", since we want to test our pass,
-  # not the one before the fixup.
-  postPatch = ''
-    patchShebangs tests
-
-    substituteInPlace src/password-store.sh \
-      --replace "@out@" "$out"
-
-    # the turning
-    sed -i -e 's@^PASS=.*''$@PASS=$out/bin/pass@' \
-           -e 's@^GPGS=.*''$@GPG=${gnupg}/bin/gpg2@' \
-           -e '/which gpg/ d' \
-      tests/setup.sh
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # 'pass edit' uses hdid, which is not available from the sandbox.
-    rm -f tests/t0200-edit-tests.sh
-    rm -f tests/t0010-generate-tests.sh
-    rm -f tests/t0020-show-tests.sh
-    rm -f tests/t0050-mv-tests.sh
-    rm -f tests/t0100-insert-tests.sh
-    rm -f tests/t0300-reencryption.sh
-    rm -f tests/t0400-grep.sh
-  '';
-
-  doCheck = false;
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ git ];
-  installCheckTarget = "test";
-
-  passthru = {
-    extensions = passExtensions;
-    withExtensions = env;
-  };
-
-  meta = {
-    description = "Stores, retrieves, generates, and synchronizes passwords securely";
-    homepage = "https://www.passwordstore.org/";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "pass";
-    maintainers = with lib.maintainers; [
-      fpletz
-      tadfisher
-      globin
-      ryan4yin
-    ];
-    platforms = lib.platforms.unix;
-
-    longDescription = ''
-      pass is a very simple password store that keeps passwords inside gpg2
-      encrypted files inside a simple directory tree residing at
-      ~/.password-store. The pass utility provides a series of commands for
-      manipulating the password store, allowing the user to add, remove, edit,
-      synchronize, generate, and manipulate passwords.
-    '';
-  };
-}
diff --git a/pkgs/tools/security/pass/extension-dir.patch b/pkgs/tools/security/pass/extension-dir.patch
deleted file mode 100644
index 028da31c4617..000000000000
--- a/pkgs/tools/security/pass/extension-dir.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/Makefile b/Makefile
-index eac2291..1b1df0a 100644
---- a/Makefile
-+++ b/Makefile
-@@ -46,12 +46,12 @@ install: install-common
- 	@install -v -d "$(DESTDIR)$(LIBDIR)/password-store" && install -m 0644 -v "$(PLATFORMFILE)" "$(DESTDIR)$(LIBDIR)/password-store/platform.sh"
- 	@install -v -d "$(DESTDIR)$(LIBDIR)/password-store/extensions"
- 	@install -v -d "$(DESTDIR)$(BINDIR)/"
--	@trap 'rm -f src/.pass' EXIT; sed 's:.*PLATFORM_FUNCTION_FILE.*:source "$(LIBDIR)/password-store/platform.sh":;s:^SYSTEM_EXTENSION_DIR=.*:SYSTEM_EXTENSION_DIR="$(LIBDIR)/password-store/extensions":' src/password-store.sh > src/.pass && \
-+	@trap 'rm -f src/.pass' EXIT; sed 's:.*PLATFORM_FUNCTION_FILE.*:source "$(LIBDIR)/password-store/platform.sh":;' src/password-store.sh > src/.pass && \
- 	install -v -d "$(DESTDIR)$(BINDIR)/" && install -m 0755 -v src/.pass "$(DESTDIR)$(BINDIR)/pass"
- else
- install: install-common
- 	@install -v -d "$(DESTDIR)$(LIBDIR)/password-store/extensions"
--	@trap 'rm -f src/.pass' EXIT; sed '/PLATFORM_FUNCTION_FILE/d;s:^SYSTEM_EXTENSION_DIR=.*:SYSTEM_EXTENSION_DIR="$(LIBDIR)/password-store/extensions":' src/password-store.sh > src/.pass && \
-+	@trap 'rm -f src/.pass' EXIT; sed '/PLATFORM_FUNCTION_FILE/d;' src/password-store.sh > src/.pass && \
- 	install -v -d "$(DESTDIR)$(BINDIR)/" && install -m 0755 -v src/.pass "$(DESTDIR)$(BINDIR)/pass"
- endif
- 
-diff --git a/src/password-store.sh b/src/password-store.sh
-index 68551a4..2f3b5b7 100755
---- a/src/password-store.sh
-+++ b/src/password-store.sh
-@@ -656,7 +656,7 @@ cmd_extension_or_show() {
- 	fi
- }
- 
--SYSTEM_EXTENSION_DIR=""
-+SYSTEM_EXTENSION_DIR="${SYSTEM_EXTENSION_DIR:-@out@/lib/password-store/extensions}"
- cmd_extension() {
- 	check_sneaky_paths "$1"
- 	local user_extension system_extension extension
diff --git a/pkgs/tools/security/pass/extensions/audit/0001-Set-base-to-an-empty-value.patch b/pkgs/tools/security/pass/extensions/audit/0001-Set-base-to-an-empty-value.patch
deleted file mode 100644
index ce6849d677f8..000000000000
--- a/pkgs/tools/security/pass/extensions/audit/0001-Set-base-to-an-empty-value.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From a2d5d973f53efb11bdcaecbd0099df9714bc287f Mon Sep 17 00:00:00 2001
-From: Maximilian Bosch <maximilian@mbosch.me>
-Date: Tue, 8 Feb 2022 19:35:35 +0100
-Subject: [PATCH] Set `base` to an empty value
-
-`DESTDIR` ensures that everything lands in the correct location (i.e.
-the target store-path on Nix), within this path, everything should be
-moved into `/lib` and `/share`.
----
- setup.py | 17 ++---------------
- 1 file changed, 2 insertions(+), 15 deletions(-)
-
-diff --git a/setup.py b/setup.py
-index 1f0a58b..f7baa41 100644
---- a/setup.py
-+++ b/setup.py
-@@ -8,21 +8,8 @@ from pathlib import Path
- 
- from setuptools import setup
- 
--share = Path(sys.prefix, 'share')
--base = '/usr'
--if os.uname().sysname == 'Darwin':
--    base = '/usr/local'
--lib = Path(base, 'lib', 'password-store', 'extensions')
--
--if '--user' in sys.argv:
--    if 'PASSWORD_STORE_EXTENSIONS_DIR' in os.environ:
--        lib = Path(os.environ['PASSWORD_STORE_EXTENSIONS_DIR'])
--    else:
--        lib = Path.home() / '.password-store' / '.extensions'
--    if 'XDG_DATA_HOME' in os.environ:
--        share = Path(os.environ['XDG_DATA_HOME'])
--    else:
--        share = Path.home() / '.local' / 'share'
-+share = Path('share')
-+lib = Path('lib', 'password-store', 'extensions')
- 
- setup(
-     data_files=[
--- 
-2.33.1
-
diff --git a/pkgs/tools/security/pass/extensions/audit/0002-Fix-audit.bash-setup.patch b/pkgs/tools/security/pass/extensions/audit/0002-Fix-audit.bash-setup.patch
deleted file mode 100644
index 5703f3c1f652..000000000000
--- a/pkgs/tools/security/pass/extensions/audit/0002-Fix-audit.bash-setup.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 8f76b32946430737f97f2702afd828b09536afd2 Mon Sep 17 00:00:00 2001
-From: Maximilian Bosch <maximilian@mbosch.me>
-Date: Sun, 15 Mar 2020 20:10:11 +0100
-Subject: [PATCH 2/2] Fix audit.bash setup
-
-This sets PASSWORD_STORE_DIR (needed by the python-code) to
-PASSWORD_STORE_DIR and properly falls back to `~/.password-store` if
-it's not set.
----
- audit.bash | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/audit.bash b/audit.bash
-index 7a973dc..c40ff76 100755
---- a/audit.bash
-+++ b/audit.bash
-@@ -17,7 +17,7 @@
- #
- 
- cmd_audit() {
--	export PASSWORD_STORE_DIR=$PREFIX GIT_DIR PASSWORD_STORE_GPG_OPTS
-+	export PASSWORD_STORE_DIR=${PASSWORD_STORE_DIR:-$HOME/.password-store} GIT_DIR PASSWORD_STORE_GPG_OPTS
- 	export X_SELECTION CLIP_TIME PASSWORD_STORE_UMASK GENERATED_LENGTH
- 	export CHARACTER_SET CHARACTER_SET_NO_SYMBOLS EXTENSIONS PASSWORD_STORE_KEY
- 	export PASSWORD_STORE_ENABLE_EXTENSIONS PASSWORD_STORE_SIGNING_KEY
--- 
-2.25.0
-
diff --git a/pkgs/tools/security/pass/extensions/audit/default.nix b/pkgs/tools/security/pass/extensions/audit/default.nix
deleted file mode 100644
index 84cc5b65aeb1..000000000000
--- a/pkgs/tools/security/pass/extensions/audit/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  pass,
-  fetchFromGitHub,
-  python3,
-  gnupg,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "pass-audit";
-  version = "1.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "roddhjav";
-    repo = "pass-audit";
-    rev = "v${version}";
-    hash = "sha256-xigP8LxRXITLF3X21zhWx6ooFNSTKGv46yFSt1dd4vs=";
-  };
-
-  patches = [
-    ./0001-Set-base-to-an-empty-value.patch
-    ./0002-Fix-audit.bash-setup.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace audit.bash \
-      --replace-fail python3 "${lib.getExe python3}"
-    rm Makefile
-    patchShebangs audit.bash
-  '';
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  build-system = with python3.pkgs; [ setuptools ];
-  dependencies = with python3.pkgs; [
-    requests
-    setuptools
-    zxcvbn
-  ];
-
-  # Tests freeze on darwin with: pass-audit-1.1 (checkPhase): EOFError
-  doCheck = !stdenv.hostPlatform.isDarwin;
-  nativeCheckInputs = [
-    python3.pkgs.green
-    pass
-    gnupg
-  ];
-  checkPhase = ''
-    python3 -m green -q
-  '';
-
-  postInstall = ''
-    mkdir -p $out/lib/password-store/extensions
-    install -m777 audit.bash $out/lib/password-store/extensions/audit.bash
-    cp -r share $out/
-    buildPythonPath "$out $dependencies"
-    wrapProgram $out/lib/password-store/extensions/audit.bash \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --run "export COMMAND"
-  '';
-
-  pythonImportsCheck = [ "pass_audit" ];
-
-  meta = {
-    description = "Pass extension for auditing your password repository";
-    homepage = "https://github.com/roddhjav/pass-audit";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ma27 ];
-  };
-}
diff --git a/pkgs/tools/security/pass/extensions/checkup.nix b/pkgs/tools/security/pass/extensions/checkup.nix
deleted file mode 100644
index 689525089b89..000000000000
--- a/pkgs/tools/security/pass/extensions/checkup.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  curl,
-  findutils,
-  gnugrep,
-  gnused,
-  shellcheck,
-}:
-
-let
-  pname = "pass-checkup";
-  version = "0.2.2";
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "etu";
-    repo = pname;
-    rev = version;
-    sha256 = "1p65yxr00k35g4bnagszp8i03pmhnrcmipgrdsawps2ba8faqp6r";
-  };
-
-  nativeBuildInputs = [ shellcheck ];
-
-  postPatch = ''
-    substituteInPlace checkup.bash \
-      --replace curl ${curl}/bin/curl \
-      --replace find ${findutils}/bin/find \
-      --replace grep ${gnugrep}/bin/grep \
-      --replace sed ${gnused}/bin/sed
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m755 checkup.bash $out/lib/password-store/extensions/checkup.bash
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Pass extension to check against the Have I been pwned API to see if your passwords are publicly leaked or not";
-    homepage = "https://github.com/etu/pass-checkup";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ etu ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/security/pass/extensions/default.nix b/pkgs/tools/security/pass/extensions/default.nix
deleted file mode 100644
index 63eb93a890fc..000000000000
--- a/pkgs/tools/security/pass/extensions/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ pkgs, ... }:
-
-let
-  inherit (pkgs) callPackage;
-in
-
-{
-  pass-audit = callPackage ./audit { };
-  pass-checkup = callPackage ./checkup.nix { };
-  pass-import = callPackage ./import.nix { };
-  pass-otp = callPackage ./otp.nix { };
-  pass-tomb = callPackage ./tomb.nix { };
-  pass-update = callPackage ./update.nix { };
-  pass-genphrase = callPackage ./genphrase.nix { };
-  pass-file = callPackage ./file.nix { };
-}
diff --git a/pkgs/tools/security/pass/extensions/file.nix b/pkgs/tools/security/pass/extensions/file.nix
deleted file mode 100644
index 1fbb73888069..000000000000
--- a/pkgs/tools/security/pass/extensions/file.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pass-file";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "dvogt23";
-    repo = "pass-file";
-    tag = finalAttrs.version;
-    hash = "sha256-18KvmcfLwelyk9RV/IMaj6O/nkQEQz84eUEB/mRaKE4=";
-  };
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    description = "Pass extension that allows to add files to password-store";
-    homepage = "https://github.com/dvogt23/pass-file";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ taranarmo ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/tools/security/pass/extensions/genphrase.nix b/pkgs/tools/security/pass/extensions/genphrase.nix
deleted file mode 100644
index 460ef0c7b03e..000000000000
--- a/pkgs/tools/security/pass/extensions/genphrase.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pass-genphrase";
-  version = "0.3";
-
-  src = fetchFromGitHub {
-    owner = "congma";
-    repo = "pass-genphrase";
-    rev = version;
-    sha256 = "01dff2jlp111y7vlmp1wbgijzphhlzc19m02fs8nzmn5vxyffanx";
-  };
-
-  dontBuild = true;
-
-  buildInputs = [ python3 ];
-
-  installTargets = [ "globalinstall" ];
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  postFixup = ''
-    substituteInPlace $out/lib/password-store/extensions/genphrase.bash \
-      --replace '$EXTENSIONS' "$out/lib/password-store/extensions/"
-  '';
-
-  meta = {
-    description = "Pass extension that generates memorable passwords";
-    homepage = "https://github.com/congma/pass-genphrase";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ seqizz ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/security/pass/extensions/import.nix b/pkgs/tools/security/pass/extensions/import.nix
deleted file mode 100644
index 8c41116bb333..000000000000
--- a/pkgs/tools/security/pass/extensions/import.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  fetchurl,
-  python3Packages,
-  gnupg,
-  pass,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "pass-import";
-  version = "3.5";
-  format = "setuptools";
-
-  src = fetchurl {
-    url = "https://github.com/roddhjav/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
-    hash = "sha256-+wrff3OxPkAGu1Mn4Kl0KN4FmvIAb+MnaERcD5ScDNc=";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    cryptography
-    defusedxml
-    jsonpath-ng
-    pyaml
-    pykeepass
-    python-magic # similar API to "file-magic", but already in nixpkgs.
-    requests
-    secretstorage
-    zxcvbn
-  ];
-
-  nativeCheckInputs = [
-    gnupg
-    pass
-    python3Packages.pytestCheckHook
-  ];
-
-  disabledTests = [
-    "test_import_gnome_keyring" # requires dbus, which pytest doesn't support
-  ];
-
-  postInstall = ''
-    mkdir -p $out/lib/password-store/extensions
-    cp import.bash $out/lib/password-store/extensions/import.bash
-    wrapProgram $out/lib/password-store/extensions/import.bash \
-      --prefix PATH : "${python3Packages.python.withPackages (_: propagatedBuildInputs)}/bin" \
-      --prefix PYTHONPATH : "$out/${python3Packages.python.sitePackages}" \
-      --run "export PREFIX"
-    cp -r share $out/
-  '';
-
-  postCheck = ''
-    $out/bin/pimport --list-exporters --list-importers
-  '';
-
-  meta = {
-    description = "Pass extension for importing data from existing password managers";
-    mainProgram = "pimport";
-    homepage = "https://github.com/roddhjav/pass-import";
-    changelog = "https://github.com/roddhjav/pass-import/blob/v${version}/CHANGELOG.rst";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      fpletz
-      tadfisher
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/security/pass/extensions/otp.nix b/pkgs/tools/security/pass/extensions/otp.nix
deleted file mode 100644
index 783334b412bd..000000000000
--- a/pkgs/tools/security/pass/extensions/otp.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  oath-toolkit,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pass-otp";
-  version = "1.2.0";
-
-  src = fetchFromGitHub {
-    owner = "tadfisher";
-    repo = "pass-otp";
-    rev = "v${version}";
-    sha256 = "0cpqrf3939hcvwg7sd8055ghc8x964ilimlri16czzx188a9jx9v";
-  };
-
-  buildInputs = [ oath-toolkit ];
-
-  dontBuild = true;
-
-  patchPhase = ''
-    sed -i -e 's|OATH=\$(which oathtool)|OATH=${oath-toolkit}/bin/oathtool|' otp.bash
-  '';
-
-  installFlags = [
-    "PREFIX=$(out)"
-    "BASHCOMPDIR=$(out)/share/bash-completion/completions"
-  ];
-
-  meta = {
-    description = "Pass extension for managing one-time-password (OTP) tokens";
-    homepage = "https://github.com/tadfisher/pass-otp";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      jwiegley
-      tadfisher
-      toonn
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/security/pass/extensions/tomb.nix b/pkgs/tools/security/pass/extensions/tomb.nix
deleted file mode 100644
index 2a8c62757e7a..000000000000
--- a/pkgs/tools/security/pass/extensions/tomb.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  tomb,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pass-tomb";
-  version = "1.3";
-
-  src = fetchFromGitHub {
-    owner = "roddhjav";
-    repo = "pass-tomb";
-    rev = "v${version}";
-    sha256 = "sha256-kbbMHmYmeyt7HM8YiNhknePm1vUaXWWXPWePKGpbU+o=";
-  };
-
-  buildInputs = [ tomb ];
-
-  dontBuild = true;
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  postFixup = ''
-    substituteInPlace $out/lib/password-store/extensions/tomb.bash \
-      --replace 'TOMB="''${PASSWORD_STORE_TOMB:-tomb}"' 'TOMB="''${PASSWORD_STORE_TOMB:-${tomb}/bin/tomb}"'
-  '';
-
-  meta = {
-    description = "Pass extension that keeps the password store encrypted inside a tomb";
-    homepage = "https://github.com/roddhjav/pass-tomb";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      fpletz
-      tadfisher
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/security/pass/extensions/update.nix b/pkgs/tools/security/pass/extensions/update.nix
deleted file mode 100644
index af8725c70f10..000000000000
--- a/pkgs/tools/security/pass/extensions/update.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pass-update";
-  version = "2.2.1";
-
-  src = fetchFromGitHub {
-    owner = "roddhjav";
-    repo = "pass-update";
-    rev = "v${version}";
-    sha256 = "sha256-NFdPnGMs8myiHufeHAQUNDUuvDzYeoWYZllI9+4HL+s=";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace "BASHCOMPDIR ?= /etc/bash_completion.d" "BASHCOMPDIR ?= $out/share/bash-completion/completions"
-  '';
-
-  dontBuild = true;
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    description = "Pass extension that provides an easy flow for updating passwords";
-    homepage = "https://github.com/roddhjav/pass-update";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      fpletz
-      tadfisher
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/security/pass/no-darwin-getopt.patch b/pkgs/tools/security/pass/no-darwin-getopt.patch
deleted file mode 100644
index 7e8b66dd7f1a..000000000000
--- a/pkgs/tools/security/pass/no-darwin-getopt.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/src/platform/darwin.sh b/src/platform/darwin.sh
-index f6cc471..e2e8bba 100644
---- a/src/platform/darwin.sh
-+++ b/src/platform/darwin.sh
-@@ -39,6 +39,5 @@ qrcode() {
- 	fi
- }
- 
--GETOPT="$({ test -x /usr/local/opt/gnu-getopt/bin/getopt && echo /usr/local/opt/gnu-getopt; } || brew --prefix gnu-getopt 2>/dev/null || { which port &>/dev/null && echo /opt/local; } || echo /usr/local)/bin/getopt"
- SHRED="srm -f -z"
- BASE64="openssl base64"
diff --git a/pkgs/tools/security/pass/set-correct-program-name-for-sleep.patch b/pkgs/tools/security/pass/set-correct-program-name-for-sleep.patch
deleted file mode 100644
index a71a279c1ef7..000000000000
--- a/pkgs/tools/security/pass/set-correct-program-name-for-sleep.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From d11261c2ad184daf6e9edd777bc8a3372c277b4b Mon Sep 17 00:00:00 2001
-From: Johannes Frankenau <johannes@frankenau.net>
-Date: Fri, 10 Aug 2018 09:49:57 +0200
-Subject: [PATCH] Patch the clip() function to work even when using
- single-binary coreutils
-
----
- src/platform/cygwin.sh | 4 ++--
- src/platform/darwin.sh | 4 ++--
- 3 files changed, 6 insertions(+), 6 deletions(-)
-
-diff --git a/src/platform/cygwin.sh b/src/platform/cygwin.sh
-index 5a8d5ea..423e0ce 100644
---- a/src/platform/cygwin.sh
-+++ b/src/platform/cygwin.sh
-@@ -3,11 +3,11 @@
- 
- clip() {
- 	local sleep_argv0="password store sleep on display $DISPLAY"
--	pkill -f "^$sleep_argv0" 2>/dev/null && sleep 0.5
-+	pkill -P $(pgrep -f "^$sleep_argv0") 2>/dev/null && sleep 0.5
- 	local before="$($BASE64 < /dev/clipboard)"
- 	echo -n "$1" > /dev/clipboard
- 	(
--		( exec -a "$sleep_argv0" sleep "$CLIP_TIME" )
-+		( exec -a "$sleep_argv0" bash <(echo sleep "$CLIP_TIME") )
- 		local now="$($BASE64 < /dev/clipboard)"
- 		[[ $now != $(echo -n "$1" | $BASE64) ]] && before="$now"
- 		echo "$before" | $BASE64 -d > /dev/clipboard
-diff --git a/src/platform/darwin.sh b/src/platform/darwin.sh
-index 342ecce..9e12837 100644
---- a/src/platform/darwin.sh
-+++ b/src/platform/darwin.sh
-@@ -3,11 +3,11 @@
- 
- clip() {
- 	local sleep_argv0="password store sleep for user $(id -u)"
--	pkill -f "^$sleep_argv0" 2>/dev/null && sleep 0.5
-+	pkill -P $(pgrep -f "^$sleep_argv0") 2>/dev/null && sleep 0.5
- 	local before="$(pbpaste | $BASE64)"
- 	echo -n "$1" | pbcopy
- 	(
--		( exec -a "$sleep_argv0" sleep "$CLIP_TIME" )
-+		( exec -a "$sleep_argv0" bash <(echo sleep "$CLIP_TIME") )
- 		local now="$(pbpaste | $BASE64)"
- 		[[ $now != $(echo -n "$1" | $BASE64) ]] && before="$now"
- 		echo "$before" | $BASE64 -d | pbcopy
--- 
-2.16.4
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94572508704c..3db4a708508e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1375,8 +1375,6 @@ with pkgs;
 
   hwi = with python3Packages; toPythonApplication hwi;
 
-  pass = callPackage ../tools/security/pass { };
-
   pass-nodmenu = pass.override {
     dmenuSupport = false;
     pass = pass-nodmenu;
