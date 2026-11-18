From: "Silvio Ankermann" <silvio@booq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcup-scp-cli: init at 1.0.3
Date: Wed, 18 Nov 2026 00:46:15 +0000
Message-ID: <589704.patch.c9442398cfb9@nixpkgs.nixlore.dev>
In-Reply-To: <589704@nixpkgs.nixlore.dev>
References: <589704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589704/commits/c9442398cfb9d943c7ff451b007ecdd0b9289d62
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcup-scp-cli/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ne/netcup-scp-cli/package.nix

diff --git a/pkgs/by-name/ne/netcup-scp-cli/package.nix b/pkgs/by-name/ne/netcup-scp-cli/package.nix
new file mode 100644
index 000000000000..f5d25a7f3021
--- /dev/null
+++ b/pkgs/by-name/ne/netcup-scp-cli/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "netcup-scp-cli";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "pavelpikta";
+    repo = "netcup-scp-cli";
+    tag = finalAttrs.version;
+    hash = "sha256-dPZtaPRTUzFxjFJp5pYRTP00KRFOVd2eHiXMKTc0a7Q=";
+  };
+  __structuredAttrs = true;
+
+  pyproject = true;
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    click
+    requests
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    responses
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/pavelpikta/netcup-scp-cli";
+    changelog = "https://github.com/pavelpikta/netcup-cli/blob/main/CHANGELOG.md";
+    description = "CLI for netcup SCP (Server Control Panel) REST API";
+    license = lib.licenses.mit;
+    mainProgram = "netcup";
+    maintainers = with lib.maintainers; [ lykos153 ];
+  };
+})
