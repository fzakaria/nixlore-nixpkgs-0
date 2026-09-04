From: "Diogo C. Cabanas" <dccabanas-dev@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zk-graph-view: init at version 0.2.0
Date: Fri, 04 Sep 2026 07:39:37 +0000
Message-ID: <559774.patch.13cc2e141fae@nixpkgs.nixlore.dev>
In-Reply-To: <559774@nixpkgs.nixlore.dev>
References: <559774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559774/commits/13cc2e141fae8aa55c6c930ec0c9a914d14ac25a
X-GitHub-Login: dccabanas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zk/zk-graph-view/package.nix | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/zk/zk-graph-view/package.nix

diff --git a/pkgs/by-name/zk/zk-graph-view/package.nix b/pkgs/by-name/zk/zk-graph-view/package.nix
new file mode 100644
index 000000000000..24d3badd2640
--- /dev/null
+++ b/pkgs/by-name/zk/zk-graph-view/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "zk-graph-view";
+  version = "0.2.0";
+  __structuredAttrs = true;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cyberSapoPerro";
+    repo = "zk-graph-view";
+    rev = "75f8e519a3acd945e4629cc7789e967386473cf2";
+    hash = "sha256-mTC4eABtm3YecWE0euWmmRcN1wta0IaEcP0X0OhruCM=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    numpy
+    pyvis
+    scipy
+    matplotlib
+    colorir
+  ];
+
+  # typing is a deprecated dependency, as it is now part of the standard library.
+  # needs to be fixed upstream
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"typing",' ""
+  '';
+
+  meta = {
+    description = "Interactive visualization of Zettelkasten graphs generated with zk";
+    homepage = "https://github.com/cyberSapoPerro/zk-graph-view";
+    license = lib.licenses.mit;
+    mainProgram = "zk-graph-view";
+    maintainers = with lib.maintainers; [
+      dccabanas
+    ];
+  };
+}
