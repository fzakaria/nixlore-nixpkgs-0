From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-pre-push: init at 0.2.1
Date: Wed, 08 Oct 2025 06:00:33 +0000
Message-ID: <449779.patch.e0345c0a7f18@nixpkgs.nixlore.dev>
In-Reply-To: <449779@nixpkgs.nixlore.dev>
References: <449779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449779/commits/e0345c0a7f185da294a7e45369bad033c32f0518
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54d5e924a3270cdc6e0c0721c49b6fee79932c7b)
---
 pkgs/by-name/jj/jj-pre-push/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/jj/jj-pre-push/package.nix

diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
new file mode 100644
index 000000000000..9b01ece64361
--- /dev/null
+++ b/pkgs/by-name/jj/jj-pre-push/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "jj-pre-push";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "acarapetis";
+    repo = "jj-pre-push";
+    tag = "v${version}";
+    hash = "sha256-9HyVWxYmemF/K3ttQ0L1lZF/XFkSeqwli/Mm+FFI8lQ=";
+  };
+
+  build-system = [
+    python3Packages.uv-build
+  ];
+
+  dependencies = with python3Packages; [
+    typer-slim
+  ];
+
+  pythonImportsCheck = [
+    "jj_pre_push"
+  ];
+
+  meta = {
+    description = "Run pre-commit.com before `jj git push`";
+    homepage = "https://github.com/acarapetis/jj-pre-push";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ xanderio ];
+    mainProgram = "jj-pre-push";
+  };
+}
