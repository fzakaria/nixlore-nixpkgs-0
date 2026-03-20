From: "JakeHPark" <me@jakepark.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moz-idb-edit: init at 0-unstable-2025-10-13
Date: Fri, 20 Mar 2026 20:56:57 +0000
Message-ID: <501762.patch.7649f068809e@nixpkgs.nixlore.dev>
In-Reply-To: <501762@nixpkgs.nixlore.dev>
References: <501762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501762/commits/7649f068809e30f1179380538a05156ff7cc40d8
X-GitHub-Login: JakeHPark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moz-idb-edit/package.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/mo/moz-idb-edit/package.nix

diff --git a/pkgs/by-name/mo/moz-idb-edit/package.nix b/pkgs/by-name/mo/moz-idb-edit/package.nix
new file mode 100644
index 000000000000..fd56edc460ea
--- /dev/null
+++ b/pkgs/by-name/mo/moz-idb-edit/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitLab,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "moz-idb-edit";
+  version = "0-unstable-2025-10-13";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "ntninja";
+    repo = "moz-idb-edit";
+    rev = "e008c289609138b6c575357b9889c0aa0ed14f07";
+    hash = "sha256-4Ddfv+MZ146mQo7zOPwcmf/gUTEB4usJWjHf6y2KZ5E=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    cramjam
+    jmespath
+  ];
+
+  pythonImportsCheck = [ "mozidbedit" ];
+
+  meta = {
+    description = "IndexedDB reader for Firefox and other MozTK applications";
+    homepage = "https://gitlab.com/ntninja/moz-idb-edit";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jakehpark ];
+    mainProgram = "moz-idb-edit";
+  };
+}
