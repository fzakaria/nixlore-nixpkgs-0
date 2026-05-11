From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/43] cve-bin-tool: migrate to by-name
Date: Mon, 11 May 2026 22:15:32 +0000
Message-ID: <519173.patch.c57c777d8f7a@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/c57c777d8f7a98eb828c9f0086bd8af4e0b42be9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cve-bin-tool/package.nix     |  88 ++++++++++++++
 pkgs/tools/security/cve-bin-tool/default.nix | 117 -------------------
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 88 insertions(+), 119 deletions(-)
 create mode 100644 pkgs/by-name/cv/cve-bin-tool/package.nix
 delete mode 100644 pkgs/tools/security/cve-bin-tool/default.nix

diff --git a/pkgs/by-name/cv/cve-bin-tool/package.nix b/pkgs/by-name/cv/cve-bin-tool/package.nix
new file mode 100644
index 000000000000..e440755fb37f
--- /dev/null
+++ b/pkgs/by-name/cv/cve-bin-tool/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+
+  # runtime-dependencies
+  google-cloud-sdk,
+
+  # tests
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cve-bin-tool";
+  version = "3.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ossf";
+    repo = "cve-bin-tool";
+    tag = "v${version}";
+    hash = "sha256-pv8XjKjZBUw5FmmUn1dakGeS1uw2xzF3wSIZOYQ2/3c=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
+    python3Packages.aiohttp
+    python3Packages.beautifulsoup4
+    python3Packages.brotlipy
+    python3Packages.cvss
+    python3Packages.distro
+    python3Packages.filetype
+    python3Packages.jinja2
+    python3Packages.jsonschema
+    python3Packages.lib4sbom
+    python3Packages.lib4vex
+    python3Packages.packageurl-python
+    python3Packages.packaging
+    python3Packages.plotly
+    python3Packages.python-gnupg
+    python3Packages.pyyaml
+    python3Packages.requests
+    python3Packages.rich
+    python3Packages.rpmfile
+    python3Packages.setuptools
+    python3Packages.xmlschema
+    python3Packages.zipp
+    python3Packages.zstandard
+  ]
+  ++ python3Packages.aiohttp.optional-dependencies.speedups;
+
+  optional-dependencies = {
+    pdf = [ python3Packages.reportlab ];
+  };
+
+  pythonRemoveDeps = [
+    # gsutil is only called as a binary at runtime instead of being used as a library
+    "gsutil"
+  ];
+
+  # don't run pytestCheckHook because it wants to open a sqlite database, access the internet, etc
+  nativeCheckInputs = [
+    versionCheckHook
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
+
+  pythonImportsCheck = [
+    "cve_bin_tool"
+    "cve_bin_tool.mismatch_loader"
+  ];
+
+  # provide gsutil
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ google-cloud-sdk ])
+  ];
+
+  meta = {
+    description = "CVE Binary Checker Tool";
+    homepage = "https://github.com/ossf/cve-bin-tool";
+    changelog = "https://github.com/ossf/cve-bin-tool/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
deleted file mode 100644
index 07ca4a07e60c..000000000000
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  aiohttp,
-  beautifulsoup4,
-  brotlipy,
-  cvss,
-  distro,
-  filetype,
-  jinja2,
-  jsonschema,
-  lib4sbom,
-  lib4vex,
-  packageurl-python,
-  packaging,
-  plotly,
-  python-gnupg,
-  pyyaml,
-  requests,
-  rich,
-  rpmfile,
-  xmlschema,
-  zipp,
-  zstandard,
-
-  # optional-dependencies
-  reportlab,
-
-  # runtime-dependencies
-  google-cloud-sdk,
-
-  # tests
-  versionCheckHook,
-}:
-
-buildPythonApplication rec {
-  pname = "cve-bin-tool";
-  version = "3.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ossf";
-    repo = "cve-bin-tool";
-    tag = "v${version}";
-    hash = "sha256-pv8XjKjZBUw5FmmUn1dakGeS1uw2xzF3wSIZOYQ2/3c=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    aiohttp
-    beautifulsoup4
-    brotlipy
-    cvss
-    distro
-    filetype
-    jinja2
-    jsonschema
-    lib4sbom
-    lib4vex
-    packageurl-python
-    packaging
-    plotly
-    python-gnupg
-    pyyaml
-    requests
-    rich
-    rpmfile
-    setuptools
-    xmlschema
-    zipp
-    zstandard
-  ]
-  ++ aiohttp.optional-dependencies.speedups;
-
-  optional-dependencies = {
-    pdf = [ reportlab ];
-  };
-
-  pythonRemoveDeps = [
-    # gsutil is only called as a binary at runtime instead of being used as a library
-    "gsutil"
-  ];
-
-  # don't run pytestCheckHook because it wants to open a sqlite database, access the internet, etc
-  nativeCheckInputs = [
-    versionCheckHook
-  ]
-  ++ lib.concatAttrValues optional-dependencies;
-
-  pythonImportsCheck = [
-    "cve_bin_tool"
-    "cve_bin_tool.mismatch_loader"
-  ];
-
-  # provide gsutil
-  makeWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ google-cloud-sdk ])
-  ];
-
-  meta = {
-    description = "CVE Binary Checker Tool";
-    homepage = "https://github.com/ossf/cve-bin-tool";
-    changelog = "https://github.com/ossf/cve-bin-tool/releases/tag/${src.tag}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b1ca817fdc9..cc938698a3d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2136,8 +2136,6 @@ with pkgs;
     ngtcp2 = ngtcp2-gnutls;
   };
 
-  cve-bin-tool = python3Packages.callPackage ../tools/security/cve-bin-tool { };
-
   dconf2nix = callPackage ../development/tools/haskell/dconf2nix { };
 
   ddcui = libsForQt5.callPackage ../applications/misc/ddcui { };
