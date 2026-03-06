From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pqc-bench: init at 0.3.0
Date: Fri, 06 Mar 2026 13:52:31 +0000
Message-ID: <497228.patch.c06b6b3ec3de@nixpkgs.nixlore.dev>
In-Reply-To: <497228@nixpkgs.nixlore.dev>
References: <497228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497228/commits/c06b6b3ec3defd266d917d0533ff390c51a5b2f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Post-Quantum Cryptography Recommendation Engine

https://github.com/csnp/pqc-bench
---
 pkgs/by-name/pq/pqc-bench/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pq/pqc-bench/package.nix

diff --git a/pkgs/by-name/pq/pqc-bench/package.nix b/pkgs/by-name/pq/pqc-bench/package.nix
new file mode 100644
index 000000000000..d3f33833c77b
--- /dev/null
+++ b/pkgs/by-name/pq/pqc-bench/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "pqc-bench";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "csnp";
+    repo = "pqc-bench";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9f4BJ7TM7hpZ4Z8TGwvo4t8Rlgx2u9U7xsE+5aCxWI8=";
+  };
+
+  build-system = with python3.pkgs; [ hatchling ];
+
+  dependencies = with python3.pkgs; [
+    rich
+    typer
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytest-cov-stub
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "pqc_bench" ];
+
+  meta = {
+    description = "Post-Quantum Cryptography Recommendation Engine";
+    homepage = "https://github.com/csnp/pqc-bench";
+    changelog = "https://github.com/csnp/pqc-bench/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pqc-bench";
+  };
+})
