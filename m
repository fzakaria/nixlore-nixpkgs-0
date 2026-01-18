From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vja: init at 4.10.1
Date: Sun, 18 Jan 2026 13:20:19 +0000
Message-ID: <481305.patch.767ea627ba01@nixpkgs.nixlore.dev>
In-Reply-To: <481305@nixpkgs.nixlore.dev>
References: <481305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481305/commits/767ea627ba01e27e7954ed059178669c611fe6f3
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vj/vja/package.nix | 44 +++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/vj/vja/package.nix

diff --git a/pkgs/by-name/vj/vja/package.nix b/pkgs/by-name/vj/vja/package.nix
new file mode 100644
index 000000000000..65c683a25c8f
--- /dev/null
+++ b/pkgs/by-name/vj/vja/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3,
+  fetchFromGitLab,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "vja";
+  version = "4.10.1";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "ce72";
+    repo = "vja";
+    tag = version;
+    hash = "sha256-J2GX0t7hPLqqI2n8H0kDboGfpRff3+lHM3026fTX5rs=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    click
+    click-aliases
+    parsedatetime
+    python-dateutil
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "vja"
+  ];
+
+  meta = {
+    description = "Command line interface for Vikunja";
+    homepage = "https://gitlab.com/ce72/vja";
+    changelog = "https://gitlab.com/ce72/vja/-/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "vja";
+    maintainers = with lib.maintainers; [ iv-nn ];
+  };
+}
