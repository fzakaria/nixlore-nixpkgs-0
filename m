From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] better-adb-sync: init at 1.4.0
Date: Tue, 04 Nov 2025 08:07:02 +0000
Message-ID: <458377.patch.16744b473511@nixpkgs.nixlore.dev>
In-Reply-To: <458377@nixpkgs.nixlore.dev>
References: <458377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458377/commits/16744b47351158691ca116e55cd43c1486d762c8
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/better-adb-sync/package.nix | 32 +++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/be/better-adb-sync/package.nix

diff --git a/pkgs/by-name/be/better-adb-sync/package.nix b/pkgs/by-name/be/better-adb-sync/package.nix
new file mode 100644
index 000000000000..35798a694888
--- /dev/null
+++ b/pkgs/by-name/be/better-adb-sync/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "better-adb-sync";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jb2170";
+    repo = "better-adb-sync";
+    rev = "v${version}";
+    hash = "sha256-ghOpcnQEZiAEZOiVWhrHa66WgiyyYQZgTJEokJFKMRs=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  pythonImportsCheck = [ "BetterADBSync" ];
+
+  meta = {
+    description = "Completely rewritten adbsync with --exclude";
+    homepage = "https://github.com/jb2170/better-adb-sync";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lucc ];
+    mainProgram = "better-adb-sync";
+  };
+}
