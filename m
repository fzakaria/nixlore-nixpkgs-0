From: "Luke Bailey" <baileylu@tcd.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vast-cli: init at 0.5.0
Date: Sat, 15 Nov 2025 13:07:50 +0000
Message-ID: <461915.patch.d37eea6b6e1a@nixpkgs.nixlore.dev>
In-Reply-To: <461915@nixpkgs.nixlore.dev>
References: <461915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461915/commits/d37eea6b6e1a2a8e8be76b7fd299ab030713a917
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vast-cli/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/va/vast-cli/package.nix

diff --git a/pkgs/by-name/va/vast-cli/package.nix b/pkgs/by-name/va/vast-cli/package.nix
new file mode 100644
index 000000000000..f9fac8c5b79e
--- /dev/null
+++ b/pkgs/by-name/va/vast-cli/package.nix
@@ -0,0 +1,55 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "vast-cli";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "vast-ai";
+    repo = "vast-cli";
+    tag = "v${version}";
+    hash = "sha256-9SEPWRZnFRjZHh2NH3rpL3cThDcUAuXmtiU4js48m0g=";
+  };
+
+  pyproject = true;
+
+  pythonRelaxDeps = true;
+
+  nativeBuildInputs = [
+    python3Packages.pythonRelaxDepsHook
+  ];
+
+  dependencies = with python3Packages; [
+    xdg
+    argcomplete
+    requests
+    borb
+    python-dateutil
+    pytz
+    urllib3
+    poetry-dynamic-versioning
+    gitpython
+    toml
+    curlify
+    setuptools
+    cryptography
+  ];
+
+  build-system = [ python3Packages.poetry-core ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Vast.ai python and cli api client";
+    homepage = "https://vast.ai";
+    changelog = "https://github.com/vast-ai/vast-cli/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ baileylu ];
+    mainProgram = "vastai";
+  };
+}
