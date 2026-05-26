From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.urllib3: use finalAttrs
Date: Tue, 26 May 2026 16:45:54 +0000
Message-ID: <524510.patch.6118e700ef7a@nixpkgs.nixlore.dev>
In-Reply-To: <524510@nixpkgs.nixlore.dev>
References: <524510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524510/commits/6118e700ef7a8f494d62002262d33ededd7963be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b353c0a0f82604f8d0ae661c268594011039606c)
---
 .../python-modules/urllib3/default.nix        | 127 +++++++++---------
 1 file changed, 62 insertions(+), 65 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
index e9e5ce9eab21..3ff4ea706250 100644
--- a/pkgs/development/python-modules/urllib3/default.nix
+++ b/pkgs/development/python-modules/urllib3/default.nix
@@ -28,79 +28,76 @@
   trustme,
 }:
 
-let
-  self = buildPythonPackage rec {
-    pname = "urllib3";
-    version = "2.7.0";
-    pyproject = true;
+buildPythonPackage (finalAttrs: {
+  pname = "urllib3";
+  version = "2.7.0";
+  pyproject = true;
 
-    src = fetchFromGitHub {
-      owner = "urllib3";
-      repo = "urllib3";
-      tag = version;
-      hash = "sha256-iN59MS5gKgDxe2v4ILrZ/1y7wV4yB1tFs4ATKppYAAk=";
-    };
+  src = fetchFromGitHub {
+    owner = "urllib3";
+    repo = "urllib3";
+    tag = finalAttrs.version;
+    hash = "sha256-iN59MS5gKgDxe2v4ILrZ/1y7wV4yB1tFs4ATKppYAAk=";
+  };
 
-    build-system = [
-      hatchling
-      hatch-vcs
-    ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
-    optional-dependencies = {
-      brotli = if isPyPy then [ brotlicffi ] else [ brotli ];
-      h2 = [ h2 ];
-      socks = [ pysocks ];
-      zstd = [ backports-zstd ];
-    };
+  optional-dependencies = {
+    brotli = if isPyPy then [ brotlicffi ] else [ brotli ];
+    h2 = [ h2 ];
+    socks = [ pysocks ];
+    zstd = [ backports-zstd ];
+  };
 
-    nativeCheckInputs = [
-      httpx
-      pyopenssl
-      pytest-socket
-      pytest-timeout
-      pytestCheckHook
-      quart
-      quart-trio
-      tornado
-      trio
-      trustme
-    ]
-    ++ lib.concatAttrValues optional-dependencies;
+  nativeCheckInputs = [
+    httpx
+    pyopenssl
+    pytest-socket
+    pytest-timeout
+    pytestCheckHook
+    quart
+    quart-trio
+    tornado
+    trio
+    trustme
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-    disabledTestMarks = [
-      "requires_network"
-    ];
+  disabledTestMarks = [
+    "requires_network"
+  ];
 
-    # Tests in urllib3 are mostly timeout-based instead of event-based and
-    # are therefore inherently flaky. On your own machine, the tests will
-    # typically build fine, but on a loaded cluster such as Hydra random
-    # timeouts will occur.
-    #
-    # The urllib3 test suite has two different timeouts in their test suite
-    # (see `test/__init__.py`):
-    # - SHORT_TIMEOUT
-    # - LONG_TIMEOUT
-    # When CI is in the env, LONG_TIMEOUT will be significantly increased.
-    # Still, failures can occur and for that reason tests are disabled.
-    doCheck = false;
+  # Tests in urllib3 are mostly timeout-based instead of event-based and
+  # are therefore inherently flaky. On your own machine, the tests will
+  # typically build fine, but on a loaded cluster such as Hydra random
+  # timeouts will occur.
+  #
+  # The urllib3 test suite has two different timeouts in their test suite
+  # (see `test/__init__.py`):
+  # - SHORT_TIMEOUT
+  # - LONG_TIMEOUT
+  # When CI is in the env, LONG_TIMEOUT will be significantly increased.
+  # Still, failures can occur and for that reason tests are disabled.
+  doCheck = false;
 
-    passthru.tests.pytest = self.overridePythonAttrs (_: {
-      doCheck = true;
-    });
+  passthru.tests.pytest = finalAttrs.finalPackage.overrideAttrs (_: {
+    doInstallCheck = true;
+  });
 
-    preCheck = ''
-      export CI # Increases LONG_TIMEOUT
-    '';
+  preCheck = ''
+    export CI # Increases LONG_TIMEOUT
+  '';
 
-    pythonImportsCheck = [ "urllib3" ];
+  pythonImportsCheck = [ "urllib3" ];
 
-    meta = {
-      description = "Powerful, user-friendly HTTP client for Python";
-      homepage = "https://github.com/urllib3/urllib3";
-      changelog = "https://github.com/urllib3/urllib3/blob/${version}/CHANGES.rst";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ fab ];
-    };
+  meta = {
+    description = "Powerful, user-friendly HTTP client for Python";
+    homepage = "https://github.com/urllib3/urllib3";
+    changelog = "https://github.com/urllib3/urllib3/blob/${finalAttrs.src.tag}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
-in
-self
+})
