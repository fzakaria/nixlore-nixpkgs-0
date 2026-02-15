From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rabbit-ng: init at 3.0.0
Date: Sun, 15 Feb 2026 09:27:30 +0000
Message-ID: <490609.patch.c438d6791cf7@nixpkgs.nixlore.dev>
In-Reply-To: <490609@nixpkgs.nixlore.dev>
References: <490609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490609/commits/c438d6791cf7758e271399d2ffa4b861d06d7693
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbit-ng/package.nix | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ra/rabbit-ng/package.nix

diff --git a/pkgs/by-name/ra/rabbit-ng/package.nix b/pkgs/by-name/ra/rabbit-ng/package.nix
new file mode 100644
index 000000000000..0ba2f4794e04
--- /dev/null
+++ b/pkgs/by-name/ra/rabbit-ng/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "rabbit-ng";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sgl-umons";
+    repo = "RABBIT-ng";
+    tag = finalAttrs.version;
+    hash = "sha256-nd1LMJSJEUMMlKc4N7mQuEcBVJpGdQdZ6thmhk5BfCI=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    ghmap
+    numpy
+    onnxruntime
+    pandas
+    python-dotenv
+    requests
+    typer
+  ];
+
+  pythonImportsCheck = [
+    "rabbit_ng"
+  ];
+
+  meta = {
+    description = "RABBIT is a machine-learning based tool designed to identify bot accounts among GitHub contributors";
+    homepage = "https://github.com/sgl-umons/RABBIT-ng";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "rabbit-ng";
+  };
+})
