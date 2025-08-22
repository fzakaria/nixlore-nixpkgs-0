From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] mobsf: init at 4.5.2
Date: Fri, 22 Aug 2025 17:25:19 +0000
Message-ID: <435936.patch.33c96ecd6082@nixpkgs.nixlore.dev>
In-Reply-To: <435936@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936/commits/33c96ecd6082b23eb8f4af8438d7a9b60e86ff2f
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mobsf/no-jadx-download.patch  |  33 ++++
 .../mo/mobsf/no-runtime-makemigrations.patch  |  20 +++
 pkgs/by-name/mo/mobsf/package.nix             | 162 ++++++++++++++++++
 .../mo/mobsf/writable-signatures.patch        |  27 +++
 4 files changed, 242 insertions(+)
 create mode 100644 pkgs/by-name/mo/mobsf/no-jadx-download.patch
 create mode 100644 pkgs/by-name/mo/mobsf/no-runtime-makemigrations.patch
 create mode 100644 pkgs/by-name/mo/mobsf/package.nix
 create mode 100644 pkgs/by-name/mo/mobsf/writable-signatures.patch

diff --git a/pkgs/by-name/mo/mobsf/no-jadx-download.patch b/pkgs/by-name/mo/mobsf/no-jadx-download.patch
new file mode 100644
index 000000000000..9b503794f96d
--- /dev/null
+++ b/pkgs/by-name/mo/mobsf/no-jadx-download.patch
@@ -0,0 +1,33 @@
+diff --git a/mobsf/MobSF/init.py b/mobsf/MobSF/init.py
+index 6ed1897..988a778 100644
+--- a/mobsf/MobSF/init.py
++++ b/mobsf/MobSF/init.py
+@@ -5,7 +5,6 @@ import random
+ import subprocess
+ import sys
+ import shutil
+-import threading
+ from hashlib import sha256
+ from pathlib import Path
+ from importlib import (
+@@ -13,7 +12,6 @@ from importlib import (
+     util,
+ )
+ 
+-from mobsf.MobSF.tools_download import install_jadx
+ from mobsf.install.windows.setup import windows_config_local
+ 
+ logger = logging.getLogger(__name__)
+@@ -47,12 +45,6 @@ def first_run(secret_file, base_dir, mobsf_home):
+         # Run Once
+         make_migrations(base_dir)
+         migrate(base_dir)
+-        # Install JADX
+-        thread = threading.Thread(
+-            target=install_jadx,
+-            name='install_jadx',
+-            args=(mobsf_home.as_posix(),))
+-        thread.start()
+         # Windows Setup
+         windows_config_local(mobsf_home.as_posix())
+     return secret_key
diff --git a/pkgs/by-name/mo/mobsf/no-runtime-makemigrations.patch b/pkgs/by-name/mo/mobsf/no-runtime-makemigrations.patch
new file mode 100644
index 000000000000..d81562e7048f
--- /dev/null
+++ b/pkgs/by-name/mo/mobsf/no-runtime-makemigrations.patch
@@ -0,0 +1,20 @@
+diff --git a/mobsf/__main__.py b/mobsf/__main__.py
+index 6f93abf..bc5618e 100644
+--- a/mobsf/__main__.py
++++ b/mobsf/__main__.py
+@@ -10,15 +10,6 @@ os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'mobsf.MobSF.settings')
+ 
+ 
+ def db():
+-    execute_from_command_line([
+-        '',
+-        'makemigrations',
+-    ])
+-    execute_from_command_line([
+-        '',
+-        'makemigrations',
+-        'StaticAnalyzer',
+-    ])
+     execute_from_command_line([
+         '',
+         'migrate',
diff --git a/pkgs/by-name/mo/mobsf/package.nix b/pkgs/by-name/mo/mobsf/package.nix
new file mode 100644
index 000000000000..fe1c985cc3d1
--- /dev/null
+++ b/pkgs/by-name/mo/mobsf/package.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  python3Packages,
+  apkid,
+  frida-tools,
+  jadx,
+  jdk_headless,
+}:
+let
+  inherit (python3Packages)
+    buildPythonApplication
+    poetry-core
+    django
+    rsa
+    requests
+    beautifulsoup4
+    colorlog
+    macholib
+    whitenoise
+    waitress
+    gunicorn
+    psutil
+    shelljob
+    asn1crypto
+    distro
+    pdfkit
+    google-play-scraper
+    frida-python
+    tldextract
+    openstep-parser
+    svgutils
+    arpy
+    apksigtool
+    tzdata
+    http-tools
+    libsast
+    paramiko
+    six
+    python3-saml
+    bcrypt
+    psycopg2-binary
+    lief
+    packaging
+    django-ratelimit
+    django-q2
+    defusedxml
+    xmlsec
+    lxml
+    bleach
+    ip2location
+    ;
+in
+buildPythonApplication (finalAttrs: {
+  pname = "mobsf";
+  version = "4.5.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MobSF";
+    repo = "Mobile-Security-Framework-MobSF";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zICRuK5NI0aPHSW7GAcFXAuLtrbckzRI/0RHJJmRFhw=";
+  };
+
+  patches = [
+    # Migrations are generated below at build time instead of on first run,
+    # which cannot write into the read-only store.
+    ./no-runtime-makemigrations.patch
+    # Signature databases are copied out of the store into MOBSF_HOME, where
+    # MobSF keeps them up to date, so they must not stay read-only.
+    ./writable-signatures.patch
+    # JADX is taken from nixpkgs instead of downloaded on first run.
+    ./no-jadx-download.patch
+  ];
+
+  build-system = [ poetry-core ];
+
+  preBuild = ''
+    export HOME="$(mktemp -d)"
+    export MOBSF_SECRET_KEY=nixpkgs
+    ${python3.pythonOnBuildForHost.interpreter} -m django makemigrations StaticAnalyzer \
+      --settings mobsf.MobSF.settings --no-header --skip-checks
+  '';
+
+  dependencies = [
+    django
+    rsa
+    requests
+    beautifulsoup4
+    colorlog
+    macholib
+    whitenoise
+    waitress
+    gunicorn
+    psutil
+    shelljob
+    asn1crypto
+    distro
+    pdfkit
+    google-play-scraper
+    frida-python
+    tldextract
+    openstep-parser
+    svgutils
+    arpy
+    apksigtool
+    tzdata
+    http-tools
+    libsast
+    paramiko
+    six
+    python3-saml
+    bcrypt
+    psycopg2-binary
+    lief
+    packaging
+    django-ratelimit
+    django-q2
+    defusedxml
+    xmlsec
+    lxml
+    bleach
+    ip2location
+    apkid
+    frida-tools
+  ];
+
+  pythonRemoveDeps = [ "bs4" ];
+
+  pythonRelaxDeps = [
+    "apkid"
+    "bcrypt"
+    "defusedxml"
+    "lief"
+    "tzdata"
+    "xmlsec"
+    "paramiko"
+  ];
+
+  # MobSF terminates itself when it cannot find a JDK.
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [ jdk_headless ]}"
+    "--set-default"
+    "MOBSF_JADX_BINARY"
+    "${jadx}/bin/jadx"
+  ];
+
+  meta = {
+    description = "Mobile Security Framework (MobSF) is an automated, all-in-one mobile application (Android/iOS/Windows) pen-testing, malware analysis and security assessment framework capable of performing static and dynamic analysis";
+    homepage = "https://github.com/MobSF/Mobile-Security-Framework-MobSF";
+    changelog = "https://github.com/MobSF/Mobile-Security-Framework-MobSF/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/mo/mobsf/writable-signatures.patch b/pkgs/by-name/mo/mobsf/writable-signatures.patch
new file mode 100644
index 000000000000..a425efb5bc54
--- /dev/null
+++ b/pkgs/by-name/mo/mobsf/writable-signatures.patch
@@ -0,0 +1,27 @@
+diff --git a/mobsf/MobSF/init.py b/mobsf/MobSF/init.py
+index 6ed1897..79cfd06 100644
+--- a/mobsf/MobSF/init.py
++++ b/mobsf/MobSF/init.py
+@@ -58,6 +58,12 @@ def first_run(secret_file, base_dir, mobsf_home):
+     return secret_key
+ 
+ 
++def make_writable(path):
++    """Restore permissions lost by copying from a read-only prefix."""
++    for entry in (path, *path.rglob('*')):
++        entry.chmod(0o755 if entry.is_dir() else 0o644)
++
++
+ def create_user_conf(mobsf_home, base_dir):
+     try:
+         config_path = mobsf_home / 'config.py'
+@@ -151,7 +157,9 @@ def get_mobsf_home(use_home, base_dir):
+         if use_home:
+             src = Path(base_dir) / 'signatures'
+             try:
++                make_writable(sig_dir)
+                 shutil.copytree(src, sig_dir, dirs_exist_ok=True)
++                make_writable(sig_dir)
+             except Exception:
+                 pass
+         return mobsf_home.as_posix()
