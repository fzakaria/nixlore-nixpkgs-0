From: "Silvio Ankermann" <silvio.ankermann@cloudandheat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaookctl: init at 0-unstable-2025-08-25
Date: Tue, 09 Sep 2025 16:11:05 +0000
Message-ID: <441498.patch.2445df419818@nixpkgs.nixlore.dev>
In-Reply-To: <441498@nixpkgs.nixlore.dev>
References: <441498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441498/commits/2445df41981877574ef63b423506f13393661321
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaookctl/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ya/yaookctl/package.nix

diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
new file mode 100644
index 000000000000..5b888664d7b0
--- /dev/null
+++ b/pkgs/by-name/ya/yaookctl/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitLab,
+  python3,
+  nix-update-script,
+}:
+python3.pkgs.buildPythonApplication {
+  pname = "yaookctl";
+  version = "0-unstable-2025-08-25";
+
+  src = fetchFromGitLab {
+    owner = "yaook";
+    repo = "yaookctl";
+    rev = "205fab35f6680d15d86ef3596fe8a12590e3916c";
+    hash = "sha256-V30581TeBtk/IvqBebsyT2lJ8bp8UkCH4AIy+mnnzCc=";
+  };
+
+  pyproject = true;
+  build-system = [ python3.pkgs.setuptools ];
+
+  dontCheckRuntimeDeps = true;
+
+  dependencies = with python3.pkgs; [
+    babel
+    click
+    click-option-group
+    kubernetes-asyncio
+    prettytable
+    typing-extensions
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    homepage = "https://gitlab.com/yaook/yaookctl";
+    description = "Toolbox for interacting with Yaook clusters";
+    license = lib.licenses.mit;
+    mainProgram = "yaookctl";
+    maintainers = with lib.maintainers; [ lykos153 ];
+  };
+}
