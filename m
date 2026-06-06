From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vsketch: init at 1.2.0
Date: Sat, 06 Jun 2026 13:43:47 +0000
Message-ID: <528799.patch.201cb8af20ea@nixpkgs.nixlore.dev>
In-Reply-To: <528799@nixpkgs.nixlore.dev>
References: <528799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528799/commits/201cb8af20ea7f411736cb5a03a6a18470ca47e6
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vsketch/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/vs/vsketch/package.nix

diff --git a/pkgs/by-name/vs/vsketch/package.nix b/pkgs/by-name/vs/vsketch/package.nix
new file mode 100644
index 000000000000..61019bf5e2c1
--- /dev/null
+++ b/pkgs/by-name/vs/vsketch/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "vsketch";
+  version = "1.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-hRYcJsmSF5+4p4q/akO3PiLgwekw4uZi0JuHebd7S+Q=";
+  };
+
+  dependencies = with python3Packages; [
+    cookiecutter
+    matplotlib
+    multiprocess
+    numpy
+    pnoise
+    pyside6
+    shapely
+    vpype
+    watchfiles
+  ];
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  meta = {
+    changelog = "https://github.com/abey79/vsketch/blob/${finalAttrs.version}/CHANGELOG.md";
+    description = "Generative plotter art environment for Python";
+    homepage = "https://github.com/abey79/vsketch";
+    license = lib.licenses.mit;
+    mainProgram = "vsk";
+    maintainers = with lib.maintainers; [ kybe236 ];
+  };
+})
