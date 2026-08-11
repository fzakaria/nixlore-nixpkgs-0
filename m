From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qcsuper: init at 2.1.3
Date: Tue, 11 Aug 2026 19:05:23 +0000
Message-ID: <551581.patch.a5942c53ec15@nixpkgs.nixlore.dev>
In-Reply-To: <551581@nixpkgs.nixlore.dev>
References: <551581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551581/commits/a5942c53ec15a8c08919f84327dfff21c8f5042b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qcsuper/package.nix | 55 +++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/qc/qcsuper/package.nix

diff --git a/pkgs/by-name/qc/qcsuper/package.nix b/pkgs/by-name/qc/qcsuper/package.nix
new file mode 100644
index 000000000000..ae973fd01d6f
--- /dev/null
+++ b/pkgs/by-name/qc/qcsuper/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+let
+  inherit (python3Packages)
+    poetry-core
+    crcmod
+    pycrate
+    pyserial
+    pyusb
+    unittestCheckHook
+    ;
+in
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "qcsuper";
+  version = "2.1.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "P1sec";
+    repo = "QCSuper";
+    tag = finalAttrs.version;
+    hash = "sha256-fsIbtfbFRrUomgUWeFIZnMIJ7XTAa3JLvyuZabfEtb4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    crcmod
+    pycrate
+    pyserial
+    pyusb
+  ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  unittestFlags = [
+    "-s"
+    "src/qcsuper/tests"
+    "-v"
+  ];
+
+  pythonImportsCheck = [ "qcsuper" ];
+
+  meta = {
+    description = "Tool to communicate with Qualcomm-based phones and modems, allowing to capture raw 2G/3G/4G radio frames";
+    homepage = "https://github.com/P1sec/QCSuper";
+    changelog = "https://github.com/P1sec/QCSuper/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
