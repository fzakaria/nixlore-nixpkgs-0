From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/38] cve-bin-tool: migrate to by-name
Date: Mon, 15 Jun 2026 15:53:11 +0000
Message-ID: <532002.patch.9f7f29865001@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/9f7f29865001a44230931e4f57f2eda29f7d41c8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eee73dc65ba509d793591a04ee41861904aba7e3)
---
 pkgs/by-name/cv/cve-bin-tool/package.nix     | 90 ++++++++++++++++++++
 pkgs/tools/security/cve-bin-tool/default.nix | 90 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 90 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/cv/cve-bin-tool/package.nix
 delete mode 100644 pkgs/tools/security/cve-bin-tool/default.nix

diff --git a/pkgs/by-name/cv/cve-bin-tool/package.nix b/pkgs/by-name/cv/cve-bin-tool/package.nix
new file mode 100644
index 000000000000..acabb46b2584
--- /dev/null
+++ b/pkgs/by-name/cv/cve-bin-tool/package.nix
@@ -0,0 +1,90 @@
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
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies =
+    with python3Packages;
+    [
+      aiohttp
+      beautifulsoup4
+      brotlipy
+      cvss
+      distro
+      filetype
+      jinja2
+      jsonschema
+      lib4sbom
+      lib4vex
+      packageurl-python
+      packaging
+      plotly
+      python-gnupg
+      pyyaml
+      requests
+      rich
+      rpmfile
+      setuptools
+      xmlschema
+      zipp
+      zstandard
+    ]
+    ++ aiohttp.optional-dependencies.speedups;
+
+  optional-dependencies = with python3Packages; {
+    pdf = [ reportlab ];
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
index acabb46b2584..000000000000
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-
-  # runtime-dependencies
-  google-cloud-sdk,
-
-  # tests
-  versionCheckHook,
-}:
-
-python3Packages.buildPythonApplication rec {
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
-  build-system = with python3Packages; [ setuptools ];
-
-  dependencies =
-    with python3Packages;
-    [
-      aiohttp
-      beautifulsoup4
-      brotlipy
-      cvss
-      distro
-      filetype
-      jinja2
-      jsonschema
-      lib4sbom
-      lib4vex
-      packageurl-python
-      packaging
-      plotly
-      python-gnupg
-      pyyaml
-      requests
-      rich
-      rpmfile
-      setuptools
-      xmlschema
-      zipp
-      zstandard
-    ]
-    ++ aiohttp.optional-dependencies.speedups;
-
-  optional-dependencies = with python3Packages; {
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
index bc8b0cc4c062..26dbcdd209ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2069,8 +2069,6 @@ with pkgs;
     ngtcp2 = ngtcp2-gnutls;
   };
 
-  cve-bin-tool = callPackage ../tools/security/cve-bin-tool { };
-
   dconf2nix = callPackage ../development/tools/haskell/dconf2nix { };
 
   inherit (callPackages ../applications/networking/p2p/deluge { })
