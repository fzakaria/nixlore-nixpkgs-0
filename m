From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pwneye: init at 1.3.2
Date: Thu, 20 Aug 2026 23:00:48 +0000
Message-ID: <554848.patch.bc9c12f1de74@nixpkgs.nixlore.dev>
In-Reply-To: <554848@nixpkgs.nixlore.dev>
References: <554848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554848/commits/bc9c12f1de74fe264623bcd251968c6455214c20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for discovering and working with ONVIF and RTSP cameras

https://github.com/Hackerest/pwneye
---
 pkgs/by-name/pw/pwneye/package.nix | 69 ++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/pw/pwneye/package.nix

diff --git a/pkgs/by-name/pw/pwneye/package.nix b/pkgs/by-name/pw/pwneye/package.nix
new file mode 100644
index 000000000000..e7f64617d048
--- /dev/null
+++ b/pkgs/by-name/pw/pwneye/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pwneye";
+  version = "1.3.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Hackerest";
+    repo = "pwneye";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CF0A4o+J7KQByoWNRbl2OGh4saqKAf6jJCGgtVQ3y6o=";
+  };
+
+  pythonRelaxDeps = true;
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    attrs
+    certifi
+    charset-normalizer
+    idna
+    ifaddr
+    isodate
+    lxml
+    markdown-it-py
+    mdurl
+    onvif-python
+    ping3
+    platformdirs
+    pygments
+    pyqt6
+    pytz
+    pyyaml
+    requests
+    requests-file
+    requests-toolbelt
+    rich
+    rich-argparse
+    urllib3
+    zeep
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  pythonImportsCheck = [ "pwneye" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for discovering and working with ONVIF and RTSP cameras";
+    homepage = "https://github.com/Hackerest/pwneye";
+    changelog = "https://github.com/Hackerest/pwneye/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pwneye";
+  };
+})
