From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyca: rename from pyCA
Date: Thu, 12 Feb 2026 04:17:55 +0000
Message-ID: <489664.patch.c90012bb27e8@nixpkgs.nixlore.dev>
In-Reply-To: <489664@nixpkgs.nixlore.dev>
References: <489664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489664/commits/c90012bb27e8d1ff09df110901cc6dfeae495b4f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 pkgs/by-name/py/pyCA/package.nix | 92 --------------------------------
 pkgs/by-name/py/pyca/package.nix | 92 ++++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix       |  1 +
 3 files changed, 93 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/by-name/py/pyCA/package.nix
 create mode 100644 pkgs/by-name/py/pyca/package.nix

diff --git a/pkgs/by-name/py/pyCA/package.nix b/pkgs/by-name/py/pyCA/package.nix
deleted file mode 100644
index 98b1f62c0e8d..000000000000
--- a/pkgs/by-name/py/pyCA/package.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  python3,
-  buildNpmPackage,
-  fetchFromGitHub,
-  jq,
-  stdenv,
-}:
-
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      # pyCA is incompatible with SQLAlchemy 2.0
-      sqlalchemy = super.sqlalchemy_1_4;
-    };
-  };
-
-  frontend = buildNpmPackage rec {
-    pname = "pyca";
-    version = "4.5";
-
-    src = fetchFromGitHub {
-      owner = "opencast";
-      repo = "pyCA";
-      rev = "v${version}";
-      sha256 = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
-    };
-
-    npmDepsHash = "sha256-0U+semrNWTkNu3uQQkiJKZT1hB0/IfkL84G7/oP8XYY=";
-
-    nativeBuildInputs = [
-      jq
-      python
-    ];
-
-    postPatch = ''
-      ${jq}/bin/jq '. += {"version": "${version}"}' < package.json > package.json.tmp
-      mv package.json.tmp package.json
-    '';
-
-    installPhase = ''
-      mkdir -p $out/static
-      cp -R pyca/ui/static/* $out/static/
-    '';
-  };
-
-in
-python3.pkgs.buildPythonApplication rec {
-  pname = "pyca";
-  version = "4.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "opencast";
-    repo = "pyCA";
-    rev = "v${version}";
-    sha256 = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  dependencies = with python.pkgs; [
-    pycurl
-    python-dateutil
-    configobj
-    sqlalchemy
-    sdnotify
-    psutil
-    flask
-    prometheus-client
-  ];
-
-  postPatch = ''
-    sed -i -e 's#static_folder=.*#static_folder="${frontend}/static")#' pyca/ui/__init__.py
-  '';
-
-  pythonImportsCheck = [ "pyca" ];
-
-  passthru = {
-    inherit frontend;
-  };
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Fully functional Opencast capture agent written in Python";
-    mainProgram = "pyca";
-    homepage = "https://github.com/opencast/pyCA";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ pmiddend ];
-  };
-}
diff --git a/pkgs/by-name/py/pyca/package.nix b/pkgs/by-name/py/pyca/package.nix
new file mode 100644
index 000000000000..82dc9b8d2372
--- /dev/null
+++ b/pkgs/by-name/py/pyca/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  python3,
+  buildNpmPackage,
+  fetchFromGitHub,
+  jq,
+  stdenv,
+}:
+
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = self: super: {
+      # pyca is incompatible with SQLAlchemy 2.0
+      sqlalchemy = super.sqlalchemy_1_4;
+    };
+  };
+
+  frontend = buildNpmPackage rec {
+    pname = "pyca";
+    version = "4.5";
+
+    src = fetchFromGitHub {
+      owner = "opencast";
+      repo = "pyCA";
+      rev = "v${version}";
+      sha256 = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
+    };
+
+    npmDepsHash = "sha256-0U+semrNWTkNu3uQQkiJKZT1hB0/IfkL84G7/oP8XYY=";
+
+    nativeBuildInputs = [
+      jq
+      python
+    ];
+
+    postPatch = ''
+      ${jq}/bin/jq '. += {"version": "${version}"}' < package.json > package.json.tmp
+      mv package.json.tmp package.json
+    '';
+
+    installPhase = ''
+      mkdir -p $out/static
+      cp -R pyca/ui/static/* $out/static/
+    '';
+  };
+
+in
+python3.pkgs.buildPythonApplication rec {
+  pname = "pyca";
+  version = "4.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "opencast";
+    repo = "pyCA";
+    rev = "v${version}";
+    sha256 = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python.pkgs; [
+    pycurl
+    python-dateutil
+    configobj
+    sqlalchemy
+    sdnotify
+    psutil
+    flask
+    prometheus-client
+  ];
+
+  postPatch = ''
+    sed -i -e 's#static_folder=.*#static_folder="${frontend}/static")#' pyca/ui/__init__.py
+  '';
+
+  pythonImportsCheck = [ "pyca" ];
+
+  passthru = {
+    inherit frontend;
+  };
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Fully functional Opencast capture agent written in Python";
+    mainProgram = "pyca";
+    homepage = "https://github.com/opencast/pyCA";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ pmiddend ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..644bfc9a1b56 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1589,6 +1589,7 @@ mapAliases {
   purple-slack = throw "'purple-slack' has been renamed to/replaced by 'pidginPackages.purple-slack'"; # Converted to throw 2025-10-27
   purple-vk-plugin = throw "'purple-vk-plugin' has been removed as upstream repository was deleted and no active forks are found."; # Added 2025-09-17
   purple-xmpp-http-upload = throw "'purple-xmpp-http-upload' has been renamed to/replaced by 'pidginPackages.purple-xmpp-http-upload'"; # Converted to throw 2025-10-27
+  pyCA = warnAlias "'pyCA' was renamed to 'pyca'" pyca; # Added 2026-02-12
   pyo3-pack = throw "'pyo3-pack' has been renamed to/replaced by 'maturin'"; # Converted to throw 2025-10-27
   pypolicyd-spf = throw "'pypolicyd-spf' has been renamed to/replaced by 'spf-engine'"; # Converted to throw 2025-10-27
   python3Full = throw "python3Full has been removed. Bluetooth support is now enabled by default. The tkinter package is available within the package set."; # Added 2025-08-30
