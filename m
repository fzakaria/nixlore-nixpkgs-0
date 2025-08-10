From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerview: init at 2025.1.1
Date: Sun, 10 Aug 2025 18:51:22 +0000
Message-ID: <432590.patch.8115523decfa@nixpkgs.nixlore.dev>
In-Reply-To: <432590@nixpkgs.nixlore.dev>
References: <432590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432590/commits/8115523decfaecb3b692a61f72900a17ff8c159f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative PowerView.ps1 script in Python

https://github.com/aniqfakhrul/powerview.py
---
 pkgs/by-name/po/powerview/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/po/powerview/package.nix

diff --git a/pkgs/by-name/po/powerview/package.nix b/pkgs/by-name/po/powerview/package.nix
new file mode 100644
index 000000000000..aba60643e759
--- /dev/null
+++ b/pkgs/by-name/po/powerview/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "powerview";
+  version = "2025.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aniqfakhrul";
+    repo = "powerview.py";
+    tag = version;
+    hash = "sha256-kA7vb3YwUlolEnSJRFi+YZoq4yZsdMG+Snk7zsyOCmQ=";
+  };
+
+  pythonRemoveDeps = [
+    "argparse"
+    "future"
+    "flask-basicauth"
+  ];
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    chardet
+    dnspython
+    dsinternals
+    flask
+    gnureadline
+    impacket
+    ldap3-bleeding-edge
+    mcp
+    pycryptodome
+    python-dateutil
+    requests-ntlm
+    tabulate
+    validators
+  ];
+
+  optional-dependencies = with python3.pkgs; {
+    mcp = [
+      mcp
+    ];
+  };
+
+  pythonImportsCheck = [ "powerview" ];
+
+  meta = {
+    description = "Alternative PowerView.ps1 script in Python";
+    homepage = "https://github.com/aniqfakhrul/powerview.py";
+    changelog = "https://github.com/aniqfakhrul/powerview.py/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "powerview";
+  };
+}
