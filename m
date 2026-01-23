From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] python3Packages.dnf-plugins-core: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:48 +0000
Message-ID: <482889.patch.d591aa47b4dd@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/d591aa47b4dd743f0644c07584446026194847b1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnf-plugins-core/package.nix  |   5 +
 .../by-name/dn/dnf-plugins-core/unwrapped.nix | 129 ++++++++++++++++++
 .../dnf-plugins-core/default.nix              | 129 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 pkgs/top-level/python-packages.nix            |   2 +-
 5 files changed, 135 insertions(+), 132 deletions(-)
 create mode 100644 pkgs/by-name/dn/dnf-plugins-core/package.nix
 create mode 100644 pkgs/by-name/dn/dnf-plugins-core/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/dnf-plugins-core/default.nix

diff --git a/pkgs/by-name/dn/dnf-plugins-core/package.nix b/pkgs/by-name/dn/dnf-plugins-core/package.nix
new file mode 100644
index 000000000000..d4affcf7d1c6
--- /dev/null
+++ b/pkgs/by-name/dn/dnf-plugins-core/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.dnf-plugins-core
diff --git a/pkgs/by-name/dn/dnf-plugins-core/unwrapped.nix b/pkgs/by-name/dn/dnf-plugins-core/unwrapped.nix
new file mode 100644
index 000000000000..cf9ace0fdf8f
--- /dev/null
+++ b/pkgs/by-name/dn/dnf-plugins-core/unwrapped.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+
+  # dependencies
+  cmake,
+  python-dateutil,
+  dbus-python,
+  dnf4,
+  gettext,
+  libcomps,
+  libdnf,
+  python,
+  rpm,
+  sphinx,
+  systemd-python,
+}:
+
+let
+  pyMajor = lib.versions.major python.version;
+in
+
+buildPythonPackage rec {
+  pname = "dnf-plugins-core";
+  version = "4.10.1";
+  pyproject = false;
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "rpm-software-management";
+    repo = "dnf-plugins-core";
+    tag = version;
+    hash = "sha256-nZyM61bQ9L4t3/fa9cP+xo9ke00e6w2Obt80OpqOG8A=";
+  };
+
+  patches = [
+    # Fix building with CMake 4
+    (fetchpatch {
+      url = "https://github.com/rpm-software-management/dnf-plugins-core/commit/1f5d725d857b61760174dd09165e885dd63762c5.patch?full_index=1";
+      hash = "sha256-dI6tVokgenb4aaLH5YuG3EZ1Ehgf/NwwPprcDWcHt2Q=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "SYSCONFDIR /etc" "SYSCONFDIR $out/etc" \
+      --replace-fail "SYSTEMD_DIR /usr/lib/systemd/system" "SYSTEMD_DIR $out/lib/systemd/system"
+    substituteInPlace doc/CMakeLists.txt \
+      --replace-fail 'SPHINX_BUILD_NAME "sphinx-build-3"' 'SPHINX_BUILD_NAME "${sphinx}/bin/sphinx-build"'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    sphinx
+  ];
+
+  propagatedBuildInputs = [
+    python-dateutil
+    dbus-python
+    dnf4.py
+    libcomps
+    libdnf
+    rpm
+    systemd-python
+  ];
+
+  cmakeFlags = [
+    "-DPYTHON_DESIRED=${pyMajor}"
+    "-DWITHOUT_LOCAL=0"
+    "-DPYTHON_INSTALL_DIR=${placeholder "out"}/${python.sitePackages}"
+  ];
+
+  postBuild = ''
+    make doc-man
+  '';
+
+  pythonImportsCheck = [
+    # This is the python module imported by dnf4 when plugins are loaded.
+    "dnfpluginscore"
+  ];
+
+  # Don't use symbolic links so argv[0] is set to the correct value.
+  postInstall = ''
+    # See https://github.com/rpm-software-management/dnf-plugins-core/blob/aee9cacdeb50768c1e869122cd432924ec533213/dnf-plugins-core.spec#L478
+    mv $out/libexec/dnf-utils-${pyMajor} $out/libexec/dnf-utils
+
+    # See https://github.com/rpm-software-management/dnf-plugins-core/blob/aee9cacdeb50768c1e869122cd432924ec533213/dnf-plugins-core.spec#L487-L503
+    bins=(
+      "debuginfo-install"
+      "needs-restarting"
+      "find-repos-of-install"
+      "repo-graph"
+      "package-cleanup"
+      "repoclosure"
+      "repodiff"
+      "repomanage"
+      "repoquery"
+      "reposync"
+      "repotrack"
+      "yum-builddep"
+      "yum-config-manager"
+      "yum-debug-dump"
+      "yum-debug-restore"
+      "yum-groups-manager"
+      "yumdownloader"
+    )
+    mkdir -p $out/bin
+    for bin in "''${bins[@]}"; do
+      ln $out/libexec/dnf-utils $out/bin/$bin
+    done
+  '';
+
+  makeWrapperArgs = [ ''--add-flags "--setopt=pluginpath=$out/${python.sitePackages}/dnf-plugins"'' ];
+
+  meta = {
+    description = "Core plugins to use with DNF package manager";
+    homepage = "https://github.com/rpm-software-management/dnf-plugins-core";
+    changelog = "https://github.com/rpm-software-management/dnf-plugins-core/releases/tag/${version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ katexochen ];
+  };
+}
diff --git a/pkgs/development/python-modules/dnf-plugins-core/default.nix b/pkgs/development/python-modules/dnf-plugins-core/default.nix
deleted file mode 100644
index cf9ace0fdf8f..000000000000
--- a/pkgs/development/python-modules/dnf-plugins-core/default.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-
-  # dependencies
-  cmake,
-  python-dateutil,
-  dbus-python,
-  dnf4,
-  gettext,
-  libcomps,
-  libdnf,
-  python,
-  rpm,
-  sphinx,
-  systemd-python,
-}:
-
-let
-  pyMajor = lib.versions.major python.version;
-in
-
-buildPythonPackage rec {
-  pname = "dnf-plugins-core";
-  version = "4.10.1";
-  pyproject = false;
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "rpm-software-management";
-    repo = "dnf-plugins-core";
-    tag = version;
-    hash = "sha256-nZyM61bQ9L4t3/fa9cP+xo9ke00e6w2Obt80OpqOG8A=";
-  };
-
-  patches = [
-    # Fix building with CMake 4
-    (fetchpatch {
-      url = "https://github.com/rpm-software-management/dnf-plugins-core/commit/1f5d725d857b61760174dd09165e885dd63762c5.patch?full_index=1";
-      hash = "sha256-dI6tVokgenb4aaLH5YuG3EZ1Ehgf/NwwPprcDWcHt2Q=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "SYSCONFDIR /etc" "SYSCONFDIR $out/etc" \
-      --replace-fail "SYSTEMD_DIR /usr/lib/systemd/system" "SYSTEMD_DIR $out/lib/systemd/system"
-    substituteInPlace doc/CMakeLists.txt \
-      --replace-fail 'SPHINX_BUILD_NAME "sphinx-build-3"' 'SPHINX_BUILD_NAME "${sphinx}/bin/sphinx-build"'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    gettext
-    sphinx
-  ];
-
-  propagatedBuildInputs = [
-    python-dateutil
-    dbus-python
-    dnf4.py
-    libcomps
-    libdnf
-    rpm
-    systemd-python
-  ];
-
-  cmakeFlags = [
-    "-DPYTHON_DESIRED=${pyMajor}"
-    "-DWITHOUT_LOCAL=0"
-    "-DPYTHON_INSTALL_DIR=${placeholder "out"}/${python.sitePackages}"
-  ];
-
-  postBuild = ''
-    make doc-man
-  '';
-
-  pythonImportsCheck = [
-    # This is the python module imported by dnf4 when plugins are loaded.
-    "dnfpluginscore"
-  ];
-
-  # Don't use symbolic links so argv[0] is set to the correct value.
-  postInstall = ''
-    # See https://github.com/rpm-software-management/dnf-plugins-core/blob/aee9cacdeb50768c1e869122cd432924ec533213/dnf-plugins-core.spec#L478
-    mv $out/libexec/dnf-utils-${pyMajor} $out/libexec/dnf-utils
-
-    # See https://github.com/rpm-software-management/dnf-plugins-core/blob/aee9cacdeb50768c1e869122cd432924ec533213/dnf-plugins-core.spec#L487-L503
-    bins=(
-      "debuginfo-install"
-      "needs-restarting"
-      "find-repos-of-install"
-      "repo-graph"
-      "package-cleanup"
-      "repoclosure"
-      "repodiff"
-      "repomanage"
-      "repoquery"
-      "reposync"
-      "repotrack"
-      "yum-builddep"
-      "yum-config-manager"
-      "yum-debug-dump"
-      "yum-debug-restore"
-      "yum-groups-manager"
-      "yumdownloader"
-    )
-    mkdir -p $out/bin
-    for bin in "''${bins[@]}"; do
-      ln $out/libexec/dnf-utils $out/bin/$bin
-    done
-  '';
-
-  makeWrapperArgs = [ ''--add-flags "--setopt=pluginpath=$out/${python.sitePackages}/dnf-plugins"'' ];
-
-  meta = {
-    description = "Core plugins to use with DNF package manager";
-    homepage = "https://github.com/rpm-software-management/dnf-plugins-core";
-    changelog = "https://github.com/rpm-software-management/dnf-plugins-core/releases/tag/${version}";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ katexochen ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9157d05dde0d..b975047b43d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -338,8 +338,6 @@ with pkgs;
     }
   );
 
-  dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
-
   dnf4 = python3Packages.callPackage ../development/python-modules/dnf4/wrapper.nix { };
 
   ebpf-verifier = callPackage ../tools/networking/ebpf-verifier {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 97927bc20209..04c6b466e1ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4515,7 +4515,7 @@ self: super: with self; {
 
   dncil = callPackage ../development/python-modules/dncil { };
 
-  dnf-plugins-core = callPackage ../development/python-modules/dnf-plugins-core { };
+  dnf-plugins-core = callPackage ../by-name/dn/dnf-plugins-core/unwrapped.nix { };
 
   dnf4 = callPackage ../development/python-modules/dnf4 { };
 
