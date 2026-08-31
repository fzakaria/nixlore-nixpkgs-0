From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] credwolf: init at 1.2.1
Date: Mon, 31 Aug 2026 08:59:09 +0000
Message-ID: <558304.patch.dd4fa5a22c5a@nixpkgs.nixlore.dev>
In-Reply-To: <558304@nixpkgs.nixlore.dev>
References: <558304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558304/commits/dd4fa5a22c5a5cf6423086486a65c0cf19efdbfe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to validate AD credentials over NTLM and Kerberos

https://github.com/StrongWind1/CredWolf
---
 pkgs/by-name/cr/credwolf/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/cr/credwolf/package.nix

diff --git a/pkgs/by-name/cr/credwolf/package.nix b/pkgs/by-name/cr/credwolf/package.nix
new file mode 100644
index 000000000000..76587c47b9b5
--- /dev/null
+++ b/pkgs/by-name/cr/credwolf/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "credwolf";
+  version = "1.2.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "StrongWind1";
+    repo = "CredWolf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R6yqaWX7RB+jElFfWec5dpBpQvlvQULEpgiiVTUzPWU=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    impacket
+    pyasn1
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "credwolf" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to validate AD credentials over NTLM and Kerberos";
+    homepage = "https://github.com/StrongWind1/CredWolf";
+    changelog = "https://github.com/StrongWind1/CredWolf/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "credwolf";
+  };
+})
