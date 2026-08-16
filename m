From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] sbom-cve-check: init at 1.3.3
Date: Sun, 16 Aug 2026 22:53:52 +0000
Message-ID: <553463.patch.a977667e5afa@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463/commits/a977667e5afa09f590906b80c6ef1b1fb344214b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lightweight SBOM CVE analysis tool

https://github.com/bootlin/sbom-cve-check
---
 pkgs/by-name/sb/sbom-cve-check/package.nix | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/sb/sbom-cve-check/package.nix

diff --git a/pkgs/by-name/sb/sbom-cve-check/package.nix b/pkgs/by-name/sb/sbom-cve-check/package.nix
new file mode 100644
index 000000000000..edc0c58c7a2a
--- /dev/null
+++ b/pkgs/by-name/sb/sbom-cve-check/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "sbom-cve-check";
+  version = "1.3.3";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bootlin";
+    repo = "sbom-cve-check";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xCMT9qA7jde5u8OlV0nbvq+FCoqvnQUfBinNKqErodY=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    argcomplete
+    backports-zstd
+    python-dateutil
+    pyyaml
+    spdx-python-model
+    tomli
+    tomli-w
+    zstandard
+  ];
+
+  pythonImportsCheck = [ "sbom_cve_check" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight SBOM CVE analysis tool";
+    homepage = "https://github.com/bootlin/sbom-cve-check";
+    changelog = "https://github.com/bootlin/sbom-cve-check/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "sbom-cve-check";
+  };
+})
