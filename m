From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kerbwolf: init at 0.4.0
Date: Mon, 31 Aug 2026 09:37:38 +0000
Message-ID: <558313.patch.b3a9e28052e5@nixpkgs.nixlore.dev>
In-Reply-To: <558313@nixpkgs.nixlore.dev>
References: <558313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558313/commits/b3a9e28052e5107dd47bbf5c0d040d80317b5709
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kerberos roasting and TGT attack toolkit for Active Directory

https://github.com/StrongWind1/KerbWolf
---
 pkgs/by-name/ke/kerbwolf/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ke/kerbwolf/package.nix

diff --git a/pkgs/by-name/ke/kerbwolf/package.nix b/pkgs/by-name/ke/kerbwolf/package.nix
new file mode 100644
index 000000000000..1070d723b1bb
--- /dev/null
+++ b/pkgs/by-name/ke/kerbwolf/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "kerbwolf";
+  version = "0.4.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "StrongWind1";
+    repo = "KerbWolf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZeczB/LgPe/F9MXfuF9bVYB0odnSRzV3FEkXNtN0BUM=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    dnspython
+    gssapi
+    impacket
+    pyasn1
+    pycryptodomex
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "kerbwolf" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Kerberos roasting and TGT attack toolkit for Active Directory";
+    homepage = "https://github.com/StrongWind1/KerbWolf";
+    changelog = "https://github.com/StrongWind1/KerbWolf/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
