From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spraycharles: init at 2.0.2
Date: Sun, 28 Dec 2025 21:12:22 +0000
Message-ID: <474884.patch.46982c66a5e8@nixpkgs.nixlore.dev>
In-Reply-To: <474884@nixpkgs.nixlore.dev>
References: <474884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474884/commits/46982c66a5e8ae5ed2be68e054fc6171e2c10bcd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Low and slow password spraying tool

https://github.com/Tw1sm/spraycharles
---
 pkgs/by-name/sp/spraycharles/package.nix | 49 ++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/sp/spraycharles/package.nix

diff --git a/pkgs/by-name/sp/spraycharles/package.nix b/pkgs/by-name/sp/spraycharles/package.nix
new file mode 100644
index 000000000000..f252fd0bef02
--- /dev/null
+++ b/pkgs/by-name/sp/spraycharles/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "spraycharles";
+  version = "2.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Tw1sm";
+    repo = "spraycharles";
+    tag = "v${version}";
+    hash = "sha256-HQ57+LBBlpjPnmgbh4+esRoIgTSE7+4JYRwHE8CTb1c=";
+  };
+
+  pythonRelaxDeps = true;
+
+  build-system = with python3.pkgs; [ poetry-core ];
+
+  dependencies = with python3.pkgs; [
+    discord-webhook
+    impacket
+    numpy
+    pymsteams
+    pyyaml
+    requests
+    requests-ntlm
+    rich
+    typer
+    typer-config
+  ];
+
+  pythonImportsCheck = [ "spraycharles" ];
+
+  # Project has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Low and slow password spraying tool";
+    homepage = "https://github.com/Tw1sm/spraycharles";
+    changelog = "https://github.com/Tw1sm/spraycharles/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "spraycharles";
+  };
+}
