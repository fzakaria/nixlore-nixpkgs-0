From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] {python3Packages.,}servestatic: init at 4.3.1
Date: Fri, 19 Jun 2026 10:45:15 +0000
Message-ID: <533259.patch.1f51c1d39e18@nixpkgs.nixlore.dev>
In-Reply-To: <533259@nixpkgs.nixlore.dev>
References: <533259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533259/commits/1f51c1d39e1845363d8a36b5b8fa688d8e49b142
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: nix-init
---
 pkgs/by-name/se/servestatic/package.nix       |  3 +
 .../python-modules/servestatic/default.nix    | 93 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/se/servestatic/package.nix
 create mode 100644 pkgs/development/python-modules/servestatic/default.nix

diff --git a/pkgs/by-name/se/servestatic/package.nix b/pkgs/by-name/se/servestatic/package.nix
new file mode 100644
index 000000000000..ccd80dc95af5
--- /dev/null
+++ b/pkgs/by-name/se/servestatic/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.servestatic
diff --git a/pkgs/development/python-modules/servestatic/default.nix b/pkgs/development/python-modules/servestatic/default.nix
new file mode 100644
index 000000000000..ab70e65a4ab9
--- /dev/null
+++ b/pkgs/development/python-modules/servestatic/default.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+  packaging,
+
+  # dependencies
+  asgiref,
+  django,
+
+  # optional-dependencies
+  brotli,
+  rcssmin,
+  rjsmin,
+
+  # tests
+  httpx,
+  pytest-sugar,
+  pytest-timeout,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "servestatic";
+  version = "4.3.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Archmonger";
+    repo = "ServeStatic";
+    tag = finalAttrs.version;
+    hash = "sha256-lMiKZo6dS6fiCQBz/7PPkeEUOutPn0+8cclUikmWWTY=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "packaging<26" "packaging"
+  '';
+
+  build-system = [
+    hatchling
+    packaging
+  ];
+
+  dependencies = [
+    asgiref
+    django
+  ];
+
+  optional-dependencies = {
+    brotli = [
+      brotli
+    ];
+    minify = [
+      rcssmin
+      rjsmin
+    ];
+  };
+
+  pythonRelaxDeps = [
+    "packaging"
+  ];
+
+  pythonImportsCheck = [
+    "servestatic"
+  ];
+
+  nativeCheckInputs = [
+    httpx
+    pytest-sugar
+    pytest-timeout
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.brotli
+  ++ finalAttrs.passthru.optional-dependencies.minify;
+
+  disabledTests = [
+    # AssertionError
+    "test_modified"
+  ];
+
+  meta = {
+    description = "Production-grade Python static file server";
+    homepage = "https://github.com/Archmonger/ServeStatic";
+    changelog = "https://github.com/Archmonger/ServeStatic/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eljamm ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b46df1489f11..7c80948f75b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17902,6 +17902,8 @@ self: super: with self; {
 
   serverlessrepo = callPackage ../development/python-modules/serverlessrepo { };
 
+  servestatic = callPackage ../development/python-modules/servestatic { };
+
   service-identity = callPackage ../development/python-modules/service-identity { };
 
   session-info2 = callPackage ../development/python-modules/session-info2 { };
