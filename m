From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odoo: always include major version in package name
Date: Mon, 09 Feb 2026 12:38:45 +0000
Message-ID: <488713.patch.1c50d06024a7@nixpkgs.nixlore.dev>
In-Reply-To: <488713@nixpkgs.nixlore.dev>
References: <488713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488713/commits/1c50d06024a78b5c856b87bd0608548760cc3af4
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odoo doesn't support a major upgrade without either a enterprise
subscription or alternativly using the OCA community provided OpenUpgrade tooling.

Our current package naming schema doesn't allow or force a user to pin a
specific version, this patch changes this. The module now set the odoo
version based on the `stateVersion` and the odoo package has been renamed
to `odoo19`.
---
 nixos/modules/services/finance/odoo.nix |  48 ++++++++---
 nixos/tests/all-tests.nix               |  13 +--
 nixos/tests/odoo.nix                    |   3 -
 pkgs/by-name/od/odoo/package.nix        | 108 ------------------------
 pkgs/by-name/od/odoo/update.sh          |  32 -------
 pkgs/by-name/od/odoo18/package.nix      |   2 +-
 pkgs/by-name/od/odoo19/package.nix      | 108 ++++++++++++++++++++++++
 pkgs/by-name/od/odoo19/update.sh        |  32 +++++++
 8 files changed, 186 insertions(+), 160 deletions(-)
 delete mode 100644 pkgs/by-name/od/odoo/package.nix
 delete mode 100755 pkgs/by-name/od/odoo/update.sh
 create mode 100644 pkgs/by-name/od/odoo19/package.nix
 create mode 100755 pkgs/by-name/od/odoo19/update.sh

diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
index 0c0c581fa987..422ca7240a85 100644
--- a/nixos/modules/services/finance/odoo.nix
+++ b/nixos/modules/services/finance/odoo.nix
@@ -7,13 +7,23 @@
 let
   cfg = config.services.odoo;
   format = pkgs.formats.ini { };
+
+  inherit (config.system) stateVersion;
 in
 {
   options = {
     services.odoo = {
       enable = lib.mkEnableOption "odoo, an open source ERP and CRM system";
 
-      package = lib.mkPackageOption pkgs "odoo" { };
+      package = lib.mkOption {
+        type = lib.types.package;
+        description = "Which package to use for the Odoo instance.";
+        relatedPackages = [
+          "odoo17"
+          "odoo18"
+          "odoo19"
+        ];
+      };
 
       addons = lib.mkOption {
         type = with lib.types; listOf package;
@@ -100,16 +110,32 @@ in
         };
       };
 
-      services.odoo.settings.options = {
-        data_dir = "/var/lib/private/odoo/data";
-        proxy_mode = cfg.domain != null;
-        # Disable the database manager by default
-        # https://www.odoo.com/documentation/master/administration/on_premise/deploy.html#database-manager-security
-        list_db = lib.mkDefault false;
-      }
-      // (lib.optionalAttrs (cfg.addons != [ ]) {
-        addons_path = lib.concatMapStringsSep "," lib.escapeShellArg cfg.addons;
-      });
+      services.odoo = {
+        package = lib.mkDefault (
+          if pkgs ? odoo then
+            throw ''
+              The `pkgs.odoo`-attribute has been removed. If it's supposed to be the default
+              odoo defined in an overlay, please set `services.odoo.package` to
+              `pkgs.odoo`.
+            ''
+          else if lib.versionOlder stateVersion "25.05" then
+            pkgs.odoo18
+          else if lib.versionOlder stateVersion "25.11" then
+            pkgs.odoo18
+          else
+            pkgs.odoo19
+        );
+        settings.options = {
+          data_dir = "/var/lib/private/odoo/data";
+          proxy_mode = cfg.domain != null;
+          # Disable the database manager by default
+          # https://www.odoo.com/documentation/master/administration/on_premise/deploy.html#database-manager-security
+          list_db = lib.mkDefault false;
+        }
+        // (lib.optionalAttrs (cfg.addons != [ ]) {
+          addons_path = lib.concatMapStringsSep "," lib.escapeShellArg cfg.addons;
+        });
+      };
 
       users.users.odoo = {
         isSystemUser = true;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 68b920a4dd41..145c8ada41b7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1157,15 +1157,18 @@ in
   ocsinventory-agent = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./ocsinventory-agent.nix { };
   octoprint = runTest ./octoprint.nix;
   oddjobd = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./oddjobd.nix { };
-  odoo = runTest ./odoo.nix;
-  odoo16 = runTest {
-    imports = [ ./odoo.nix ];
-    _module.args.package = pkgs.odoo16;
-  };
   odoo17 = runTest {
     imports = [ ./odoo.nix ];
     _module.args.package = pkgs.odoo17;
   };
+  odoo18 = runTest {
+    imports = [ ./odoo.nix ];
+    _module.args.package = pkgs.odoo18;
+  };
+  odoo19 = runTest {
+    imports = [ ./odoo.nix ];
+    _module.args.package = pkgs.odoo19;
+  };
   oh-my-zsh = runTest ./oh-my-zsh.nix;
   oku = runTest ./oku.nix;
   olivetin = runTest ./olivetin.nix;
diff --git a/nixos/tests/odoo.nix b/nixos/tests/odoo.nix
index 8bc768d13e92..258b42ad1cd9 100644
--- a/nixos/tests/odoo.nix
+++ b/nixos/tests/odoo.nix
@@ -1,15 +1,12 @@
 {
   package,
   lib,
-  pkgs,
   ...
 }:
 {
   name = "odoo";
   meta.maintainers = with lib.maintainers; [ mkg20001 ];
 
-  _module.args.package = lib.mkDefault pkgs.odoo;
-
   nodes.server = {
     services.nginx = {
       enable = true;
diff --git a/pkgs/by-name/od/odoo/package.nix b/pkgs/by-name/od/odoo/package.nix
deleted file mode 100644
index 2de0d3e4d2ff..000000000000
--- a/pkgs/by-name/od/odoo/package.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  lib,
-  fetchzip,
-  python312,
-  rtlcss,
-  wkhtmltopdf,
-  nixosTests,
-}:
-
-let
-  odoo_version = "19.0";
-  odoo_release = "20260104";
-  python = python312.override {
-    self = python;
-  };
-in
-python.pkgs.buildPythonApplication rec {
-  pname = "odoo";
-  version = "${odoo_version}.${odoo_release}";
-  pyproject = true;
-
-  src = fetchzip {
-    # find latest version on https://nightly.odoo.com/${odoo_version}/nightly/src
-    url = "https://nightly.odoo.com/${odoo_version}/nightly/src/odoo_${version}.zip";
-    name = "odoo-${version}";
-    hash = "sha256-JsbJ39zPZm4eyRTXkvdCMHwYaA08yUxZXcLglRn3kWs="; # odoo
-  };
-
-  makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        wkhtmltopdf
-        rtlcss
-      ]
-    }"
-  ];
-
-  build-system = with python.pkgs; [
-    setuptools
-    distutils
-  ];
-
-  dependencies = with python.pkgs; [
-    asn1crypto
-    babel
-    cbor2
-    chardet
-    cryptography
-    docutils
-    freezegun
-    geoip2
-    gevent
-    greenlet
-    idna
-    jinja2
-    libsass
-    lxml
-    lxml-html-clean
-    markupsafe
-    num2words
-    ofxparse
-    openpyxl
-    passlib
-    pillow
-    polib
-    psutil
-    psycopg2
-    pyopenssl
-    pypdf2
-    pyserial
-    python-dateutil
-    python-ldap
-    python-stdnum
-    pytz
-    pyusb
-    qrcode
-    reportlab
-    requests
-    rjsmin
-    urllib3
-    vobject
-    werkzeug
-    xlrd
-    xlsxwriter
-    xlwt
-    zeep
-  ];
-
-  # takes 5+ minutes and there are not files to strip
-  dontStrip = true;
-
-  passthru = {
-    updateScript = ./update.sh;
-    tests = {
-      inherit (nixosTests) odoo;
-    };
-  };
-
-  meta = {
-    description = "Open Source ERP and CRM";
-    homepage = "https://www.odoo.com/";
-    license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [
-      mkg20001
-      siriobalmelli
-    ];
-  };
-}
diff --git a/pkgs/by-name/od/odoo/update.sh b/pkgs/by-name/od/odoo/update.sh
deleted file mode 100755
index 2265f9048c0e..000000000000
--- a/pkgs/by-name/od/odoo/update.sh
+++ /dev/null
@@ -1,32 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused nix coreutils nix-prefetch
-# shellcheck shell=bash
-
-set -euo pipefail
-
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
-PKG=$(basename "$SCRIPT_DIR")
-
-LATEST="18" # increment manually
-VERSION="${PKG/#odoo}"
-VERSION="${VERSION:-$LATEST}.0"
-
-RELEASE="$(
-    curl "https://nightly.odoo.com/$VERSION/nightly/src/" |
-        sed -nE 's/.*odoo_'"$VERSION"'.(20[0-9]{6}).tar.gz.*/\1/p' |
-        tail -n 1
-)"
-
-latestVersion="$VERSION.$RELEASE"
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; $PKG.version or (lib.getVersion $PKG)" | tr -d '"')
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "$PKG is up-to-date: $currentVersion"
-    exit 0
-fi
-
-cd "$SCRIPT_DIR"
-
-sed -ri "s| hash.+ # odoo| hash = \"$(nix-prefetch -q fetchzip --option extra-experimental-features flakes --url "https://nightly.odoo.com/${VERSION}/nightly/src/odoo_${latestVersion}.zip")\"; # odoo|g" package.nix
-sed -ri "s|odoo_version = .+|odoo_version = \"$VERSION\";|" package.nix
-sed -ri "s|odoo_release = .+|odoo_release = \"$RELEASE\";|" package.nix
diff --git a/pkgs/by-name/od/odoo18/package.nix b/pkgs/by-name/od/odoo18/package.nix
index 4aae1d5e6d03..af443693db23 100644
--- a/pkgs/by-name/od/odoo18/package.nix
+++ b/pkgs/by-name/od/odoo18/package.nix
@@ -94,7 +94,7 @@ python.pkgs.buildPythonApplication rec {
   passthru = {
     updateScript = ./update.sh;
     tests = {
-      inherit (nixosTests) odoo;
+      inherit (nixosTests) odoo18;
     };
   };
 
diff --git a/pkgs/by-name/od/odoo19/package.nix b/pkgs/by-name/od/odoo19/package.nix
new file mode 100644
index 000000000000..c6a9f9c110e6
--- /dev/null
+++ b/pkgs/by-name/od/odoo19/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  fetchzip,
+  python312,
+  rtlcss,
+  wkhtmltopdf,
+  nixosTests,
+}:
+
+let
+  odoo_version = "19.0";
+  odoo_release = "20260104";
+  python = python312.override {
+    self = python;
+  };
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "odoo";
+  version = "${odoo_version}.${odoo_release}";
+  pyproject = true;
+
+  src = fetchzip {
+    # find latest version on https://nightly.odoo.com/${odoo_version}/nightly/src
+    url = "https://nightly.odoo.com/${odoo_version}/nightly/src/odoo_${version}.zip";
+    name = "odoo-${version}";
+    hash = "sha256-JsbJ39zPZm4eyRTXkvdCMHwYaA08yUxZXcLglRn3kWs="; # odoo
+  };
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        wkhtmltopdf
+        rtlcss
+      ]
+    }"
+  ];
+
+  build-system = with python.pkgs; [
+    setuptools
+    distutils
+  ];
+
+  dependencies = with python.pkgs; [
+    asn1crypto
+    babel
+    cbor2
+    chardet
+    cryptography
+    docutils
+    freezegun
+    geoip2
+    gevent
+    greenlet
+    idna
+    jinja2
+    libsass
+    lxml
+    lxml-html-clean
+    markupsafe
+    num2words
+    ofxparse
+    openpyxl
+    passlib
+    pillow
+    polib
+    psutil
+    psycopg2
+    pyopenssl
+    pypdf2
+    pyserial
+    python-dateutil
+    python-ldap
+    python-stdnum
+    pytz
+    pyusb
+    qrcode
+    reportlab
+    requests
+    rjsmin
+    urllib3
+    vobject
+    werkzeug
+    xlrd
+    xlsxwriter
+    xlwt
+    zeep
+  ];
+
+  # takes 5+ minutes and there are not files to strip
+  dontStrip = true;
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests = {
+      inherit (nixosTests) odoo19;
+    };
+  };
+
+  meta = {
+    description = "Open Source ERP and CRM";
+    homepage = "https://www.odoo.com/";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [
+      mkg20001
+      siriobalmelli
+    ];
+  };
+}
diff --git a/pkgs/by-name/od/odoo19/update.sh b/pkgs/by-name/od/odoo19/update.sh
new file mode 100755
index 000000000000..2265f9048c0e
--- /dev/null
+++ b/pkgs/by-name/od/odoo19/update.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused nix coreutils nix-prefetch
+# shellcheck shell=bash
+
+set -euo pipefail
+
+SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
+PKG=$(basename "$SCRIPT_DIR")
+
+LATEST="18" # increment manually
+VERSION="${PKG/#odoo}"
+VERSION="${VERSION:-$LATEST}.0"
+
+RELEASE="$(
+    curl "https://nightly.odoo.com/$VERSION/nightly/src/" |
+        sed -nE 's/.*odoo_'"$VERSION"'.(20[0-9]{6}).tar.gz.*/\1/p' |
+        tail -n 1
+)"
+
+latestVersion="$VERSION.$RELEASE"
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; $PKG.version or (lib.getVersion $PKG)" | tr -d '"')
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "$PKG is up-to-date: $currentVersion"
+    exit 0
+fi
+
+cd "$SCRIPT_DIR"
+
+sed -ri "s| hash.+ # odoo| hash = \"$(nix-prefetch -q fetchzip --option extra-experimental-features flakes --url "https://nightly.odoo.com/${VERSION}/nightly/src/odoo_${latestVersion}.zip")\"; # odoo|g" package.nix
+sed -ri "s|odoo_version = .+|odoo_version = \"$VERSION\";|" package.nix
+sed -ri "s|odoo_release = .+|odoo_release = \"$RELEASE\";|" package.nix
