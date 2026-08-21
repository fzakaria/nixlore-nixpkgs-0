From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adpathfinder: init at 1.2.0
Date: Fri, 21 Aug 2026 22:39:05 +0000
Message-ID: <555227.patch.acfe23f1ac85@nixpkgs.nixlore.dev>
In-Reply-To: <555227@nixpkgs.nixlore.dev>
References: <555227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555227/commits/acfe23f1ac85b7ea84e4b19f4dd1ad4c72a39051
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attack path mapping for Active Directory, ADCS, SCCM and MSSQL

https://github.com/NetSPI/AD-PathFinder
---
 pkgs/by-name/ad/adpathfinder/package.nix | 48 ++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ad/adpathfinder/package.nix

diff --git a/pkgs/by-name/ad/adpathfinder/package.nix b/pkgs/by-name/ad/adpathfinder/package.nix
new file mode 100644
index 000000000000..223fcfafc5b6
--- /dev/null
+++ b/pkgs/by-name/ad/adpathfinder/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "adpathfinder";
+  version = "1.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NetSPI";
+    repo = "AD-PathFinder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UZMULUs/0zm7iU7nh5E3z1oKHRMmUG6pYsYudNWaL/E=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    argcomplete
+    beautifulsoup4
+    colorama
+    neo4j
+    prompt-toolkit
+    requests
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Attack path mapping for Active Directory, ADCS, SCCM and MSSQL";
+    homepage = "https://github.com/NetSPI/AD-PathFinder";
+    changelog = "https://github.com/NetSPI/AD-PathFinder/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "adpathfinder";
+  };
+})
