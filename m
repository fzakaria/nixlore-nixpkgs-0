From: "ricmaps" <ricardomapurungajunior@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] leet-helix: init at 0.2.3-unstable-2026-02-24
Date: Thu, 19 Feb 2026 23:34:42 +0000
Message-ID: <492301.patch.52e826e1b4b0@nixpkgs.nixlore.dev>
In-Reply-To: <492301@nixpkgs.nixlore.dev>
References: <492301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492301/commits/52e826e1b4b0d3e74f16004c23c4ac14ae6a280d
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leet-helix/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/le/leet-helix/package.nix

diff --git a/pkgs/by-name/le/leet-helix/package.nix b/pkgs/by-name/le/leet-helix/package.nix
new file mode 100644
index 000000000000..fe4b233459d2
--- /dev/null
+++ b/pkgs/by-name/le/leet-helix/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "leet-helix";
+  version = "0.2.3-unstable-2026-02-24";
+
+  src = fetchFromGitHub {
+    owner = "Jarrlist";
+    repo = "LeetHelix";
+    rev = "d6e07920242ce852453d3d3b47d9418fda8baa8a";
+    hash = "sha256-29RMI66tvSJxh1P2osRCJLvIXbwPy2lPPqtEsKQIWe4=";
+  };
+
+  pyproject = true;
+
+  dependencies = with python3Packages; [
+    typer
+    rich
+    sqlmodel
+    sqlite-utils
+  ];
+
+  build-system = [ python3Packages.hatchling ];
+
+  # necessary for tests which require a writable home
+  preBuild = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  doCheck = true;
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=HEAD" ]; };
+
+  meta = {
+    description = "Game to practice your Helix editor skills with code challenges";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/Jarrlist/LeetHelix";
+    maintainers = [ lib.maintainers.ricardomaps ];
+    platforms = lib.platforms.all;
+    mainProgram = "leet";
+  };
+}
