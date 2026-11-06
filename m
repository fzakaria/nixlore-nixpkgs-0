From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.talon: init at 1.7.1
Date: Fri, 06 Nov 2026 12:36:04 +0000
Message-ID: <583995.patch.6d52c2700745@nixpkgs.nixlore.dev>
In-Reply-To: <583995@nixpkgs.nixlore.dev>
References: <583995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583995/commits/6d52c270074550d52045bc1ad11e905d0a1d69d7
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/talon/default.nix          | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/talon/default.nix

diff --git a/pkgs/development/python-modules/talon/default.nix b/pkgs/development/python-modules/talon/default.nix
new file mode 100644
index 000000000000..830f74e0e59b
--- /dev/null
+++ b/pkgs/development/python-modules/talon/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  python,
+  setuptools,
+  cssselect,
+  html5lib,
+  lxml,
+  regex,
+
+  mock,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "talon";
+  version = "1.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mailgun";
+    repo = "talon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WYZ7tHh0fdAiWtMMomBv9MPcCfLEk1jvNa/ADDc02ck=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    cssselect
+    html5lib
+    lxml
+    regex
+  ];
+
+  postInstall = ''
+    ln -s talon $out/${python.sitePackages}/talon_core
+  '';
+
+  pythonImportsCheck = [
+    "talon"
+    "talon_core"
+  ];
+
+  nativeCheckInputs = [
+    mock
+    pytestCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Mailgun library to extract message quotations and signatures";
+    homepage = "https://github.com/mailgun/talon";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    # dependency for Karrot https://nlnet.nl/project/Karrot-UX/
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebd480a2f722..c923e5b7dca9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20793,6 +20793,10 @@ self: super: with self; {
 
   takethetime = callPackage ../development/python-modules/takethetime { };
 
+  talon = callPackage ../development/python-modules/talon { };
+
+  talon-core = talon;
+
   tami4edgeapi = callPackage ../development/python-modules/tami4edgeapi { };
 
   tank-utility = callPackage ../development/python-modules/tank-utility { };
