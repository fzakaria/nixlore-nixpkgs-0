From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.trailbase: init at 0.7.2
Date: Fri, 14 Aug 2026 19:10:07 +0000
Message-ID: <552737.patch.ec2d39e9afa3@nixpkgs.nixlore.dev>
In-Reply-To: <552737@nixpkgs.nixlore.dev>
References: <552737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552737/commits/ec2d39e9afa3388a4e847c480e7d3caea84c34e1
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python client for TrailBase. Tests run against the packaged server.

Assisted-by: Grok 4.6 (xAI)
---
 .../python-modules/trailbase/default.nix      | 85 +++++++++++++++++++
 .../trailbase/use-packaged-server.patch       | 24 ++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 111 insertions(+)
 create mode 100644 pkgs/development/python-modules/trailbase/default.nix
 create mode 100644 pkgs/development/python-modules/trailbase/use-packaged-server.patch

diff --git a/pkgs/development/python-modules/trailbase/default.nix b/pkgs/development/python-modules/trailbase/default.nix
new file mode 100644
index 000000000000..b0c1ef17a86e
--- /dev/null
+++ b/pkgs/development/python-modules/trailbase/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  pythonOlder,
+  httpx,
+  pyjwt,
+  cryptography,
+  pytestCheckHook,
+  mintotp,
+  trailbase,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "trailbase";
+  version = "0.7.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-iWdxMgjEPd5RkCRY3JnzuaJ1nW6LOESciTB6j2lzPzM=";
+  };
+
+  # Tests are not on PyPI.
+  prePatch = ''
+    cp -r ${trailbase.src}/client/python/tests tests
+    chmod -R u+w tests
+  '';
+
+  patches = [ ./use-packaged-server.patch ];
+
+  build-system = [ poetry-core ];
+
+  pythonRelaxDeps = [
+    "httpx"
+    "cryptography"
+  ];
+
+  dependencies = [
+    cryptography
+    httpx
+    pyjwt
+  ];
+
+  nativeCheckInputs = [
+    mintotp
+    pytestCheckHook
+    trailbase
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    export TRAILBASE_BIN=${lib.getExe trailbase}
+    export TRAILBASE_TESTFIXTURE="$TMPDIR/testfixture"
+    cp -r ${trailbase.src}/client/testfixture "$TRAILBASE_TESTFIXTURE"
+    chmod -R u+w "$TRAILBASE_TESTFIXTURE"
+
+    # promote_anonymous tries to send mail; the fixture has no SMTP.
+    mkdir -p "$TMPDIR/bin"
+    printf '%s\n' '#!/bin/sh' 'cat >/dev/null' > "$TMPDIR/bin/sendmail"
+    chmod +x "$TMPDIR/bin/sendmail"
+    export PATH="$TMPDIR/bin:$PATH"
+  '';
+
+  pythonImportsCheck = [ "trailbase" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TrailBase client for Python";
+    homepage = "https://pypi.org/project/trailbase/";
+    changelog = "https://github.com/trailbaseio/trailbase/releases";
+    license = with lib.licenses; [
+      asl20
+      osl3
+    ];
+    maintainers = [ lib.maintainers.lucasew ];
+    teams = [ lib.teams.ngi ];
+  };
+})
diff --git a/pkgs/development/python-modules/trailbase/use-packaged-server.patch b/pkgs/development/python-modules/trailbase/use-packaged-server.patch
new file mode 100644
index 000000000000..6fe12376fd8a
--- /dev/null
+++ b/pkgs/development/python-modules/trailbase/use-packaged-server.patch
@@ -0,0 +1,24 @@
+--- a/tests/test_client.py
++++ b/tests/test_client.py
+@@ -37,19 +37,12 @@
+     process: None | subprocess.Popen[bytes]
+ 
+     def __init__(self) -> None:
+-        cwd = os.getcwd()
+-        traildepot = "../testfixture" if cwd.endswith("python") else "client/testfixture"
+-
+-        logger.info("Building TrailBase")
+-        build = subprocess.run(["cargo", "build"])
+-        assert build.returncode == 0, f"{build.stderr}"
++        traildepot = os.environ["TRAILBASE_TESTFIXTURE"]
+ 
+         logger.info("Starting TrailBase")
+         self.process = subprocess.Popen(
+             [
+-                "cargo",
+-                "run",
+-                "--",
++                os.environ.get("TRAILBASE_BIN", "trail"),
+                 "--data-dir",
+                 traildepot,
+                 "run",
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52fd6db199fd..04de9e0acbb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20699,6 +20699,8 @@ self: super: with self; {
 
   trafilatura = callPackage ../development/python-modules/trafilatura { };
 
+  trailbase = callPackage ../development/python-modules/trailbase { inherit (pkgs) trailbase; };
+
   trailrunner = callPackage ../development/python-modules/trailrunner { };
 
   trainer = callPackage ../development/python-modules/trainer { };
