From: "claymorwan" <claymorwan@fembois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lncur: init at 1.1.0
Date: Wed, 14 Jan 2026 20:38:27 +0000
Message-ID: <480152.patch.4f2677cf9c1c@nixpkgs.nixlore.dev>
In-Reply-To: <480152@nixpkgs.nixlore.dev>
References: <480152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480152/commits/4f2677cf9c1cdbf6dfbf9325b8fabab870b1ff8a
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lncur/package.nix | 48 +++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ln/lncur/package.nix

diff --git a/pkgs/by-name/ln/lncur/package.nix b/pkgs/by-name/ln/lncur/package.nix
new file mode 100644
index 000000000000..ba45f624587c
--- /dev/null
+++ b/pkgs/by-name/ln/lncur/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitea,
+
+  # build-system
+  hatch,
+
+  versionCheckHook,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "lncur";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "claymorwan";
+    repo = "lncur";
+    rev = "v${version}";
+    hash = "sha256-J6mucNUpmgZrQ7iMqh1cdc0gY0GuXwpzlx9QPgUfhtg=";
+  };
+
+  build-system = [
+    hatch
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/lncur";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    changelog = "https://codeberg.org/claymorwan/lncur/releases/tag/v${version}";
+    description = "Python CLI easily symlink files when porting Windows cursors to Linux";
+    homepage = "https://codeberg.org/claymorwan/lncur";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      claymorwan
+    ];
+  };
+}
