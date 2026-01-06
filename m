From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyfish: init at 0-unstable-2024-05-27
Date: Tue, 06 Jan 2026 19:16:05 +0000
Message-ID: <477526.patch.f6384eae1e76@nixpkgs.nixlore.dev>
In-Reply-To: <477526@nixpkgs.nixlore.dev>
References: <477526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477526/commits/f6384eae1e76dd85c79954d74e69690accaeb0a4
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfish/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/je/jellyfish/package.nix

diff --git a/pkgs/by-name/je/jellyfish/package.nix b/pkgs/by-name/je/jellyfish/package.nix
new file mode 100644
index 000000000000..99613f9960db
--- /dev/null
+++ b/pkgs/by-name/je/jellyfish/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "jellyfish";
+  version = "0-unstable-2024-05-27";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "codereport";
+    repo = "jellyfish";
+    rev = "611fdf45c8950dfc06d22c2638aa73f9560203b4";
+    hash = "sha256-IwqXR7oeQjFV4MGadqg1Y6a5tUYb3MdT2L6kDs5JvTo=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [ python3Packages.sympy ];
+
+  # there are no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Extension of the Jelly programming language created by Dennis Mitchell";
+    homepage = "https://github.com/codereport/jellyfish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "jelly";
+  };
+}
