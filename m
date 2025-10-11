From: "chuck" <chuckorde@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] specify-cli: init at 0.0.19
Date: Sat, 11 Oct 2025 22:39:15 +0000
Message-ID: <451163.patch.a1bad9f5a2e4@nixpkgs.nixlore.dev>
In-Reply-To: <451163@nixpkgs.nixlore.dev>
References: <451163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451163/commits/a1bad9f5a2e4c1acf0b571255ecd218774fd120c
X-GitHub-Login: chuckorde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/specify/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sp/specify/package.nix

diff --git a/pkgs/by-name/sp/specify/package.nix b/pkgs/by-name/sp/specify/package.nix
new file mode 100644
index 000000000000..8723490d90c9
--- /dev/null
+++ b/pkgs/by-name/sp/specify/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+
+  pname = "specify";
+  version = "0.0.62";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "github";
+    repo = "spec-kit";
+    tag = "v${version}";
+    hash = "sha256-WT1M6M/i9UHsFkbNEFp572tqGxEiFvl+EDDoCF6achU=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = with python3Packages; [
+    typer
+    rich
+    httpx
+    platformdirs
+    readchar
+    truststore
+  ];
+
+  meta = {
+    description = "CLI tool to bootstraps projects for SDD and works with AI coding agents";
+    homepage = "https://github.com/github/spec-kit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chuckorde ];
+  };
+}
