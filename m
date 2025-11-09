From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.systemd-python: rename from systemd
Date: Sun, 09 Nov 2025 20:55:41 +0000
Message-ID: <460153.patch.2e8b033772d5@nixpkgs.nixlore.dev>
In-Reply-To: <460153@nixpkgs.nixlore.dev>
References: <460153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460153/commits/2e8b033772d53b450c381e5f2ae0febc2cd61431
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The former is what the package is called on PyPI.
---
 pkgs/by-name/fa/fail2ban/package.nix          |  2 +-
 pkgs/by-name/jo/journalwatch/package.nix      |  2 +-
 .../ma/matrix-synapse-unwrapped/package.nix   |  2 +-
 pkgs/by-name/ma/matrix-synapse/package.nix    |  2 +-
 pkgs/by-name/on/onboard/package.nix           |  2 +-
 pkgs/by-name/op/openvpn3/package.nix          |  2 +-
 pkgs/by-name/py/pykms/package.nix             |  2 +-
 .../dnf-plugins-core/default.nix              |  4 +-
 .../python-modules/swh-core/default.nix       |  4 +-
 .../python-modules/swh-objstorage/default.nix |  4 +-
 .../python-modules/systemd-python/default.nix | 59 +++++++++++++++++++
 .../python-modules/systemd/default.nix        | 56 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 14 files changed, 76 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/development/python-modules/systemd-python/default.nix
 delete mode 100644 pkgs/development/python-modules/systemd/default.nix

diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix
index 7038122ab0d6..13165ea62bd5 100644
--- a/pkgs/by-name/fa/fail2ban/package.nix
+++ b/pkgs/by-name/fa/fail2ban/package.nix
@@ -30,7 +30,7 @@ python3.pkgs.buildPythonApplication rec {
   pythonPath =
     with python3.pkgs;
     lib.optionals stdenv.hostPlatform.isLinux [
-      systemd
+      systemd-python
       pyinotify
 
       # https://github.com/fail2ban/fail2ban/issues/3787, remove it in the next release
diff --git a/pkgs/by-name/jo/journalwatch/package.nix b/pkgs/by-name/jo/journalwatch/package.nix
index b7c2a10c41b2..30d3fde59354 100644
--- a/pkgs/by-name/jo/journalwatch/package.nix
+++ b/pkgs/by-name/jo/journalwatch/package.nix
@@ -24,7 +24,7 @@ python3Packages.buildPythonApplication rec {
 
   build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3Packages; [ systemd ];
+  dependencies = with python3Packages; [ systemd-python ];
 
   nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index 4ba829f3b248..8a9863f7d70b 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -108,7 +108,7 @@ python3Packages.buildPythonApplication rec {
       authlib
     ];
     systemd = [
-      systemd
+      systemd-python
     ];
     url-preview = [
       lxml
diff --git a/pkgs/by-name/ma/matrix-synapse/package.nix b/pkgs/by-name/ma/matrix-synapse/package.nix
index e1e8e264b1f8..38609ee1ba2d 100644
--- a/pkgs/by-name/ma/matrix-synapse/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse/package.nix
@@ -7,7 +7,7 @@
     "postgres"
     "url-preview"
   ]
-  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform matrix-synapse-unwrapped.python.pkgs.systemd) "systemd",
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform matrix-synapse-unwrapped.python.pkgs.systemd-python) "systemd",
   plugins ? [ ],
 }:
 
diff --git a/pkgs/by-name/on/onboard/package.nix b/pkgs/by-name/on/onboard/package.nix
index 6de18aa2945f..e54a7bd835de 100644
--- a/pkgs/by-name/on/onboard/package.nix
+++ b/pkgs/by-name/on/onboard/package.nix
@@ -103,7 +103,7 @@ python3.pkgs.buildPythonApplication rec {
     pyatspi
     pycairo
     pygobject3
-    systemd
+    systemd-python
   ];
 
   propagatedUserEnvPkgs = [ dconf ];
diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
index 6eb179c1612f..10560959b300 100644
--- a/pkgs/by-name/op/openvpn3/package.nix
+++ b/pkgs/by-name/op/openvpn3/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
   pythonPath = python3.withPackages (ps: [
     ps.dbus-python
     ps.pygobject3
-    ps.systemd
+    ps.systemd-python
   ]);
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/py/pykms/package.nix b/pkgs/by-name/py/pykms/package.nix
index a00cdbe4b45c..46fa64fb1d49 100644
--- a/pkgs/by-name/py/pykms/package.nix
+++ b/pkgs/by-name/py/pykms/package.nix
@@ -48,7 +48,7 @@ pypkgs.buildPythonApplication rec {
   sourceRoot = "${src.name}/py-kms";
 
   propagatedBuildInputs = with pypkgs; [
-    systemd
+    systemd-python
     pytz
     tzlocal
     dnspython
diff --git a/pkgs/development/python-modules/dnf-plugins-core/default.nix b/pkgs/development/python-modules/dnf-plugins-core/default.nix
index 2b5432e7c6a1..906fe2de124d 100644
--- a/pkgs/development/python-modules/dnf-plugins-core/default.nix
+++ b/pkgs/development/python-modules/dnf-plugins-core/default.nix
@@ -15,7 +15,7 @@
   python,
   rpm,
   sphinx,
-  systemd,
+  systemd-python,
 }:
 
 let
@@ -68,7 +68,7 @@ buildPythonPackage rec {
     libcomps
     libdnf
     rpm
-    systemd
+    systemd-python
   ];
 
   cmakeFlags = [
diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
index abe4979eb1f1..3ce0191925f6 100644
--- a/pkgs/development/python-modules/swh-core/default.nix
+++ b/pkgs/development/python-modules/swh-core/default.nix
@@ -29,7 +29,7 @@
   pytest-postgresql,
   pytz,
   requests-mock,
-  systemd,
+  systemd-python,
   types-deprecated,
   types-psycopg2,
   types-pytz,
@@ -90,7 +90,7 @@ buildPythonPackage rec {
     pytest-postgresql
     pytz
     requests-mock
-    systemd
+    systemd-python
     types-deprecated
     types-psycopg2
     types-pytz
diff --git a/pkgs/development/python-modules/swh-objstorage/default.nix b/pkgs/development/python-modules/swh-objstorage/default.nix
index 5dda6b224fa5..ee234b521c95 100644
--- a/pkgs/development/python-modules/swh-objstorage/default.nix
+++ b/pkgs/development/python-modules/swh-objstorage/default.nix
@@ -31,7 +31,7 @@
   pytest-postgresql,
   requests-mock,
   requests-toolbelt,
-  systemd,
+  systemd-python,
   types-python-dateutil,
   types-pyyaml,
   types-requests,
@@ -96,7 +96,7 @@ buildPythonPackage rec {
     pytest-postgresql
     requests-mock
     requests-toolbelt
-    systemd
+    systemd-python
     types-python-dateutil
     types-pyyaml
     types-requests
diff --git a/pkgs/development/python-modules/systemd-python/default.nix b/pkgs/development/python-modules/systemd-python/default.nix
new file mode 100644
index 000000000000..e680a563bad2
--- /dev/null
+++ b/pkgs/development/python-modules/systemd-python/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  libredirect,
+  systemd,
+  pkg-config,
+  pytest,
+  python,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "systemd-python";
+  version = "235";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "systemd";
+    repo = "python-systemd";
+    tag = "v${version}";
+    hash = "sha256-8p4m4iM/z4o6PHRQIpuSXb64tPTWGlujEYCDVLiIt2o=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ systemd ];
+
+  nativeCheckInputs = [
+    libredirect.hook
+    pytest
+  ];
+
+  checkPhase = ''
+    echo "12345678901234567890123456789012" > machine-id
+    export NIX_REDIRECTS=/etc/machine-id=$(realpath machine-id) \
+
+    # Those tests assume /etc/machine-id to be available
+    # But our redirection technique does not work apparently
+    pytest $out/${python.sitePackages}/systemd -k 'not test_get_machine and not test_get_machine_app_specific and not test_reader_this_machine'
+  '';
+
+  pythonImportsCheck = [
+    "systemd.journal"
+    "systemd.id128"
+    "systemd.daemon"
+    "systemd.login"
+  ];
+
+  meta = with lib; {
+    description = "Python module for native access to the systemd facilities";
+    homepage = "https://www.freedesktop.org/software/systemd/python-systemd/";
+    changelog = "https://github.com/systemd/python-systemd/blob/v${version}/NEWS";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/development/python-modules/systemd/default.nix b/pkgs/development/python-modules/systemd/default.nix
deleted file mode 100644
index 72fe6ed5cd2b..000000000000
--- a/pkgs/development/python-modules/systemd/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  libredirect,
-  systemd,
-  pkg-config,
-  pytest,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "systemd";
-  version = "235";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "systemd";
-    repo = "python-systemd";
-    rev = "v${version}";
-    hash = "sha256-8p4m4iM/z4o6PHRQIpuSXb64tPTWGlujEYCDVLiIt2o=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ systemd ];
-
-  nativeCheckInputs = [
-    libredirect.hook
-    pytest
-  ];
-
-  checkPhase = ''
-    echo "12345678901234567890123456789012" > machine-id
-    export NIX_REDIRECTS=/etc/machine-id=$(realpath machine-id) \
-
-    # Those tests assume /etc/machine-id to be available
-    # But our redirection technique does not work apparently
-    pytest $out/${python.sitePackages}/systemd -k 'not test_get_machine and not test_get_machine_app_specific and not test_reader_this_machine'
-  '';
-
-  pythonImportsCheck = [
-    "systemd.journal"
-    "systemd.id128"
-    "systemd.daemon"
-    "systemd.login"
-  ];
-
-  meta = with lib; {
-    description = "Python module for native access to the systemd facilities";
-    homepage = "https://www.freedesktop.org/software/systemd/python-systemd/";
-    changelog = "https://github.com/systemd/python-systemd/blob/v${version}/NEWS";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ raitobezarius ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6031507b5b91..189327506239 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -444,6 +444,7 @@ mapAliases {
   subunit2sql = throw "subunit2sql has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   supervise_api = throw "'supervise_api' has been renamed to/replaced by 'supervise-api'"; # Converted to throw 2025-10-29
   synologydsm-api = throw "'synologydsm-api' has been renamed to/replaced by 'py-synologydsm-api'"; # Converted to throw 2025-10-29
+  systemd = throw "systemd was removed because it was misnamed; use systemd-python instead"; # added 2025-11-09
   sysv_ipc = throw "'sysv_ipc' has been renamed to/replaced by 'sysv-ipc'"; # Converted to throw 2025-10-29
   tensorflow-bin_2 = throw "'tensorflow-bin_2' has been renamed to/replaced by 'tensorflow-bin'"; # Converted to throw 2025-10-29
   tensorflow-build_2 = throw "'tensorflow-build_2' has been renamed to/replaced by 'tensorflow-build'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99e66e842b76..901b98d4a711 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18136,7 +18136,9 @@ self: super: with self; {
 
   systembridgemodels = callPackage ../development/python-modules/systembridgemodels { };
 
-  systemd = callPackage ../development/python-modules/systemd { inherit (pkgs) systemd; };
+  systemd-python = callPackage ../development/python-modules/systemd-python {
+    inherit (pkgs) systemd;
+  };
 
   systemdunitparser = callPackage ../development/python-modules/systemdunitparser { };
 
