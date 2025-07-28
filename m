From: "Nika Krasnova" <nika@nikableh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lswmi: init at 1.2.0
Date: Mon, 28 Jul 2025 11:07:18 +0000
Message-ID: <429057.patch.106f7cde7cc6@nixpkgs.nixlore.dev>
In-Reply-To: <429057@nixpkgs.nixlore.dev>
References: <429057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429057/commits/106f7cde7cc637e427582af33de5004b38c6cacf
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lswmi/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ls/lswmi/package.nix

diff --git a/pkgs/by-name/ls/lswmi/package.nix b/pkgs/by-name/ls/lswmi/package.nix
new file mode 100644
index 000000000000..dd11838a6442
--- /dev/null
+++ b/pkgs/by-name/ls/lswmi/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "lswmi";
+  version = "1.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Wer-Wolf";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-zggtVh34SoNjSfNqMDrnyjiU0sUT6+6cdmfPaSbf7YQ=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  meta = {
+    description = "Utility to retrieve information about WMI devices on Linux";
+    homepage = "https://github.com/Wer-Wolf/lswmi";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.nikableh ];
+    mainProgram = "lswmi";
+  };
+}
