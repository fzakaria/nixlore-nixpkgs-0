From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ntdswolf: init at 0.6.1
Date: Mon, 31 Aug 2026 10:34:10 +0000
Message-ID: <558345.patch.34c34c440401@nixpkgs.nixlore.dev>
In-Reply-To: <558345@nixpkgs.nixlore.dev>
References: <558345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558345/commits/34c34c440401180a2787419bd07530df81282366
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Offline NTDS.dit parser and credential extractor for Active
Directory forensics

https://github.com/StrongWind1/NTDSWolf
---
 pkgs/by-name/nt/ntdswolf/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/nt/ntdswolf/package.nix

diff --git a/pkgs/by-name/nt/ntdswolf/package.nix b/pkgs/by-name/nt/ntdswolf/package.nix
new file mode 100644
index 000000000000..68028d2fb608
--- /dev/null
+++ b/pkgs/by-name/nt/ntdswolf/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ntdswolf";
+  version = "0.6.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "StrongWind1";
+    repo = "NTDSWolf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dPL8qnByz1ALyQLPAzQp0yaDLKYuqXVAlrdZ7lnrRNU=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    dissect-database
+    dissect-regf
+    dpapi-ng
+    pycryptodome
+    rich
+    typer
+    typing-extensions
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "ntdswolf" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Offline NTDS.dit parser and credential extractor for Active Directory forensics";
+    homepage = "https://github.com/StrongWind1/NTDSWolf";
+    changelog = "https://github.com/StrongWind1/NTDSWolf/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "ntdswolf";
+  };
+})
