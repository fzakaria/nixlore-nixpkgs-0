From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inventree-plugin-creator: init at 1.15.1
Date: Mon, 13 Apr 2026 05:01:46 +0000
Message-ID: <509455.patch.cfa8e0634ab5@nixpkgs.nixlore.dev>
In-Reply-To: <509455@nixpkgs.nixlore.dev>
References: <509455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509455/commits/cfa8e0634ab5fe7fd8747e99f06b062db65c421f
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/inventree-plugin-creator/package.nix   | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/in/inventree-plugin-creator/package.nix

diff --git a/pkgs/by-name/in/inventree-plugin-creator/package.nix b/pkgs/by-name/in/inventree-plugin-creator/package.nix
new file mode 100644
index 000000000000..a8e7b047f5d2
--- /dev/null
+++ b/pkgs/by-name/in/inventree-plugin-creator/package.nix
@@ -0,0 +1,35 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pyproject = true;
+  pname = "inventree";
+  version = "1.15.1";
+  src = fetchFromGitHub {
+    owner = "inventree";
+    repo = "plugin-creator";
+    tag = "${version}";
+    hash = "sha256-6sQL2ZizlMVrjhQExp8Piry1C0SxFM8hOn3l9ZlUIDA=";
+  };
+
+  dependencies = with python3Packages; [
+    appdirs
+    cookiecutter
+    license
+    questionary
+    twine
+  ];
+
+  build-system = [ python3Packages.setuptools ];
+
+  meta = {
+    description = "Command line tool for scaffolding a new InvenTree plugin";
+    homepage = "https://github.com/inventree/plugin-creator";
+    changelog = "https://github.com/inventree/plugin-creator/releases/tag/${version}";
+    license = lib.licenses.mit;
+    mainProgram = "create-inventree-plugin";
+    maintainers = with lib.maintainers; [ gigahawk ];
+  };
+}
