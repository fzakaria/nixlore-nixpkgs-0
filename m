From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: migrate to by-name
Date: Fri, 03 Apr 2026 17:44:03 +0000
Message-ID: <506355.patch.0fb4a6fee47c@nixpkgs.nixlore.dev>
In-Reply-To: <506355@nixpkgs.nixlore.dev>
References: <506355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506355/commits/0fb4a6fee47c30b68285fd54d63f9dad7086a9f7
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/glances/default.nix | 120 -------------------
 pkgs/by-name/gl/glances/package.nix          | 108 +++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 108 insertions(+), 122 deletions(-)
 delete mode 100644 pkgs/applications/system/glances/default.nix
 create mode 100644 pkgs/by-name/gl/glances/package.nix

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
deleted file mode 100644
index 3feb79caab1a..000000000000
--- a/pkgs/applications/system/glances/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  stdenv,
-  buildPythonApplication,
-  fetchFromGitHub,
-  isPyPy,
-  lib,
-  chevron,
-  defusedxml,
-  packaging,
-  psutil,
-  pyinstrument,
-  setuptools,
-  nixosTests,
-  pytestCheckHook,
-  which,
-  podman,
-  selenium,
-  python-jose,
-  # Optional dependencies:
-  fastapi,
-  jinja2,
-  pysnmp,
-  hddtemp,
-  uvicorn,
-  requests,
-  prometheus-client,
-  shtab,
-}:
-
-buildPythonApplication (finalAttrs: {
-  pname = "glances";
-  version = "4.5.2";
-  pyproject = true;
-
-  disabled = isPyPy;
-
-  src = fetchFromGitHub {
-    owner = "nicolargo";
-    repo = "glances";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-o/q/zW7lRKQg+u4XblwNIswCVIroMdeUaPTNkN8QKwo=";
-  };
-
-  build-system = [ setuptools ];
-
-  # On Darwin this package segfaults due to mismatch of pure and impure
-  # CoreFoundation. This issues was solved for binaries but for interpreted
-  # scripts a workaround below is still required.
-  # Relevant: https://github.com/NixOS/nixpkgs/issues/24693
-  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isDarwin [
-    "--set"
-    "DYLD_FRAMEWORK_PATH"
-    "/System/Library/Frameworks"
-  ];
-
-  # some tests fail in darwin sandbox
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  dependencies = [
-    defusedxml
-    packaging
-    psutil
-    pyinstrument
-    pysnmp
-    fastapi
-    uvicorn
-    requests
-    jinja2
-    python-jose
-    which
-    prometheus-client
-    shtab
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux hddtemp;
-
-  passthru.tests = {
-    service = nixosTests.glances;
-  };
-
-  nativeCheckInputs = [
-    chevron
-    which
-    pytestCheckHook
-    selenium
-    podman
-  ];
-
-  disabledTestPaths = [
-    # Message: Unable to obtain driver for chrome
-    "tests/test_webui.py"
-  ];
-
-  disabledTests = [
-    # Upstream bug: diskio plugin doesn't check if args is None before accessing attributes
-    # Bug report: https://github.com/nicolargo/glances/issues/3429
-    "test_msg_curse_returns_list"
-    "test_msg_curse_with_max_width"
-    # Network test expects visible network interfaces
-    # Default config hides loopback and interfaces without IP (glances.conf)
-    # In Nix sandbox environment, this results in zero visible interfaces
-    "test_glances_api_plugin_network"
-    # Test always returns 3 plugin updates, but needs >=5 to not fail
-    # May be an upstream bug, see: https://github.com/nicolargo/glances/issues/3430
-    "test_perf_update"
-    # Upstream pipe handling currently fails under the new 4.5.2 sanitization coverage
-    "test_pipe"
-  ];
-
-  meta = {
-    homepage = "https://nicolargo.github.io/glances/";
-    description = "Cross-platform curses-based monitoring tool";
-    mainProgram = "glances";
-    changelog = "https://github.com/nicolargo/glances/blob/${finalAttrs.src.tag}/NEWS.rst";
-    license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [
-      koral
-      miniharinn
-    ];
-  };
-})
diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
new file mode 100644
index 000000000000..c5929080386a
--- /dev/null
+++ b/pkgs/by-name/gl/glances/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  hddtemp,
+  nixosTests,
+  podman,
+  python3Packages,
+  which,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "glances";
+  version = "4.5.2";
+  pyproject = true;
+
+  disabled = python3Packages.isPyPy;
+
+  src = fetchFromGitHub {
+    owner = "nicolargo";
+    repo = "glances";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o/q/zW7lRKQg+u4XblwNIswCVIroMdeUaPTNkN8QKwo=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  # On Darwin this package segfaults due to mismatch of pure and impure
+  # CoreFoundation. This issues was solved for binaries but for interpreted
+  # scripts a workaround below is still required.
+  # Relevant: https://github.com/NixOS/nixpkgs/issues/24693
+  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--set"
+    "DYLD_FRAMEWORK_PATH"
+    "/System/Library/Frameworks"
+  ];
+
+  # some tests fail in darwin sandbox
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  dependencies =
+    with python3Packages;
+    [
+      defusedxml
+      packaging
+      psutil
+      pyinstrument
+      pysnmp
+      fastapi
+      uvicorn
+      requests
+      jinja2
+      python-jose
+      prometheus-client
+      shtab
+    ]
+    ++ [ which ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ hddtemp ];
+
+  passthru.tests = {
+    service = nixosTests.glances;
+  };
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      chevron
+      pytestCheckHook
+      selenium
+    ]
+    ++ [
+      podman
+      which
+    ];
+
+  disabledTestPaths = [
+    # Message: Unable to obtain driver for chrome
+    "tests/test_webui.py"
+  ];
+
+  disabledTests = [
+    # Upstream bug: diskio plugin doesn't check if args is None before accessing attributes
+    # Bug report: https://github.com/nicolargo/glances/issues/3429
+    "test_msg_curse_returns_list"
+    "test_msg_curse_with_max_width"
+    # Network test expects visible network interfaces
+    # Default config hides loopback and interfaces without IP (glances.conf)
+    # In Nix sandbox environment, this results in zero visible interfaces
+    "test_glances_api_plugin_network"
+    # Test always returns 3 plugin updates, but needs >=5 to not fail
+    # May be an upstream bug, see: https://github.com/nicolargo/glances/issues/3430
+    "test_perf_update"
+    # Upstream pipe handling currently fails under the new 4.5.2 sanitization coverage
+    "test_pipe"
+  ];
+
+  meta = {
+    homepage = "https://nicolargo.github.io/glances/";
+    description = "Cross-platform curses-based monitoring tool";
+    mainProgram = "glances";
+    changelog = "https://github.com/nicolargo/glances/blob/${finalAttrs.src.tag}/NEWS.rst";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [
+      koral
+      miniharinn
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 033bc0eac052..34b85cecae09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1535,8 +1535,6 @@ with pkgs;
 
   gistyc = with python3Packages; toPythonApplication gistyc;
 
-  glances = python3Packages.callPackage ../applications/system/glances { };
-
   glm_1_0_1 = callPackage ../by-name/gl/glm/1_0_1.nix { };
 
   go2tv-lite = go2tv.override { withGui = false; };
