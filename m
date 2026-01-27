From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pretix.plugins.payone: init at 1.4.1
Date: Tue, 27 Jan 2026 22:07:47 +0000
Message-ID: <484534.patch.023a7c34cce5@nixpkgs.nixlore.dev>
In-Reply-To: <484534@nixpkgs.nixlore.dev>
References: <484534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484534/commits/023a7c34cce5be07f8b5973f162e91d850d5cad2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/pretix/plugins/payone/package.nix      | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretix/plugins/payone/package.nix

diff --git a/pkgs/by-name/pr/pretix/plugins/payone/package.nix b/pkgs/by-name/pr/pretix/plugins/payone/package.nix
new file mode 100644
index 000000000000..02f4c23a4fd6
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/payone/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pretix-plugin-build,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pretix-payone";
+  version = "1.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-payone";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-8DXORej+OJ65l/KGcanavHU4rabK9qTSnRPbdCidkgQ=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "pretix_payone"
+  ];
+
+  meta = {
+    description = "Pretix payment plugin for PAYONE";
+    homepage = "https://github.com/pretix/pretix-payone";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
