From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qlever-control: init at 0.5.46
Date: Tue, 21 Apr 2026 16:02:30 +0000
Message-ID: <512128.patch.6f5bd533e417@nixpkgs.nixlore.dev>
In-Reply-To: <512128@nixpkgs.nixlore.dev>
References: <512128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512128/commits/6f5bd533e4179b562f7772c3ceadefd8ddacf41c
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlever-control/package.nix | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ql/qlever-control/package.nix

diff --git a/pkgs/by-name/ql/qlever-control/package.nix b/pkgs/by-name/ql/qlever-control/package.nix
new file mode 100644
index 000000000000..8477626654ac
--- /dev/null
+++ b/pkgs/by-name/ql/qlever-control/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "qlever-control";
+  version = "0.5.46";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "qlever-dev";
+    repo = "qlever-control";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vXSVrNfz4gRBCrTi0D+sXtfsAZwv7HO67zs7wh98cOY=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    argcomplete
+    psutil
+    pyyaml
+    rdflib
+    requests-sse
+    termcolor
+    tqdm
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "qlever"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Command-line tool for controlling the QLever graph database";
+    homepage = "https://github.com/qlever-dev/qlever-control";
+    mainProgram = "qlever";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
