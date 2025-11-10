From: "Alexandru Tocar" <alexandru.tocar@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stef: init at 1.0.9
Date: Mon, 10 Nov 2025 13:48:54 +0000
Message-ID: <460347.patch.4cda59f12b47@nixpkgs.nixlore.dev>
In-Reply-To: <460347@nixpkgs.nixlore.dev>
References: <460347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460347/commits/4cda59f12b47f7deab0725e28bed9932822750bc
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stef/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/st/stef/package.nix

diff --git a/pkgs/by-name/st/stef/package.nix b/pkgs/by-name/st/stef/package.nix
new file mode 100644
index 000000000000..bf2b3e4db7a9
--- /dev/null
+++ b/pkgs/by-name/st/stef/package.nix
@@ -0,0 +1,42 @@
+{
+  python3Packages,
+  fetchPypi,
+  lib,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "stef";
+  version = "1.0.9";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-zUmCgfTomEQk6ipbOKF41bdarWWqXsjhBxbg1oe3aIY=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    docker
+    termcolor
+  ];
+
+  pythonImportsCheck = [
+    "stef.base"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Submission TEst Framework";
+    longDescription = ''
+      Testing framework for stdin/stdout. Its intended use is automatically testing submissions of students.
+    '';
+    homepage = "https://pypi.org/project/stef";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alexandrutocar ];
+    mainProgram = "stef_runtests";
+  };
+}
