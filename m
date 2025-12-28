From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taskhound: init at 1.0.0
Date: Sun, 28 Dec 2025 21:48:08 +0000
Message-ID: <474894.patch.fc9a272de3a8@nixpkgs.nixlore.dev>
In-Reply-To: <474894@nixpkgs.nixlore.dev>
References: <474894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474894/commits/fc9a272de3a8cf146319913af861851ae811ef8b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to enumerate privileged Scheduled Tasks on Remote Systems

https://github.com/1r0BIT/TaskHound
---
 pkgs/by-name/ta/taskhound/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ta/taskhound/package.nix

diff --git a/pkgs/by-name/ta/taskhound/package.nix b/pkgs/by-name/ta/taskhound/package.nix
new file mode 100644
index 000000000000..367465d81fcf
--- /dev/null
+++ b/pkgs/by-name/ta/taskhound/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "taskhound";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "1r0BIT";
+    repo = "TaskHound";
+    tag = "v${version}";
+    hash = "sha256-qQ1OpJCgMcRKGkZCRjLiUO+u4SSIA/qExzq2K7m7BD8=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    bhopengraph
+    dnspython
+    impacket
+    ldap3
+    neo4j
+    pycryptodome
+    requests
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "taskhound" ];
+
+  meta = {
+    description = "Tool to enumerate privileged Scheduled Tasks on Remote Systems";
+    homepage = "https://github.com/1r0BIT/TaskHound";
+    changelog = "https://github.com/1r0BIT/TaskHound/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "taskhound";
+  };
+}
