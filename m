From: "NullString1" <kernd2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] objection: init at 1.12.3
Date: Sat, 23 Aug 2025 20:10:42 +0000
Message-ID: <436279.patch.0d0230faad1c@nixpkgs.nixlore.dev>
In-Reply-To: <436279@nixpkgs.nixlore.dev>
References: <436279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436279/commits/0d0230faad1c521d3f2ccd7d94a0a11698c3bbfa
X-GitHub-Login: NullString1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objection/package.nix | 64 +++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ob/objection/package.nix

diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
new file mode 100644
index 000000000000..2e3f5f1b6ab9
--- /dev/null
+++ b/pkgs/by-name/ob/objection/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  frida-tools,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "objection";
+  version = "1.12.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sensepost";
+    repo = "objection";
+    tag = version;
+    hash = "sha256-xOqBYwpq46czRZggTNmNcqGqTA8omTLiOeZaF7zSvxo=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  buildInputs = [
+    frida-tools
+  ];
+
+  dependencies = with python3Packages; [
+    frida-python
+    prompt-toolkit
+    click
+    tabulate
+    semver
+    delegator-py
+    requests
+    flask
+    pygments
+    setuptools
+    packaging
+    litecli
+  ];
+
+  pythonImportsCheck = [
+    "objection"
+  ];
+
+  doCheck = true;
+
+  pythonRuntimeDepsCheck = true;
+
+  meta = {
+    description = "Runtime mobile exploration toolkit, powered by Frida";
+    longDescription = ''
+      objection is a runtime mobile exploration toolkit, powered by Frida,
+      built to help you assess the security posture of your mobile applications,
+      without needing a jailbreak.
+    '';
+    homepage = "https://github.com/sensepost/objection";
+    changelog = "https://github.com/sensepost/objection/releases/tag/${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nullstring1 ];
+    mainProgram = "objection";
+  };
+}
