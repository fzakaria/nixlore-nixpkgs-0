From: "Sebastian Loschert" <sebastian.loschert@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] import-linter: init at 2.5.2
Date: Sun, 26 Oct 2025 18:13:03 +0000
Message-ID: <455958.patch.1e5569bed071@nixpkgs.nixlore.dev>
In-Reply-To: <455958@nixpkgs.nixlore.dev>
References: <455958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455958/commits/1e5569bed071b572cf7fd0afb25f5bd59afd1a80
X-GitHub-Login: sloschert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/import-linter/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/im/import-linter/package.nix

diff --git a/pkgs/by-name/im/import-linter/package.nix b/pkgs/by-name/im/import-linter/package.nix
new file mode 100644
index 000000000000..e1c1cf721a3d
--- /dev/null
+++ b/pkgs/by-name/im/import-linter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "import-linter";
+  version = "2.5.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "import_linter";
+    hash = "sha256-2PLcZDKXXMNe3EzAv88bgR8FUAs3fODD9icp1o9Gxpg=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    hatchling
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    grimp
+    typing-extensions
+  ];
+
+  meta = {
+    description = "Enforces rules for the imports within and between Python packages";
+    homepage = "https://github.com/seddonym/import-linter/";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ sloschert ];
+    mainProgram = "lint-imports";
+  };
+
+}
