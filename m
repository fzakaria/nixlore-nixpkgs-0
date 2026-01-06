From: "Spencer Pogorzelski" <34356756+spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] angr-management: init at 9.2.130
Date: Tue, 06 Jan 2026 19:53:05 +0000
Message-ID: <477533.patch.75a1257881cf@nixpkgs.nixlore.dev>
In-Reply-To: <477533@nixpkgs.nixlore.dev>
References: <477533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477533/commits/75a1257881cf72453ef0575da9b14a3f45ad86b9
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angr-management/package.nix | 61 +++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/an/angr-management/package.nix

diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
new file mode 100644
index 000000000000..a6d2d6131b12
--- /dev/null
+++ b/pkgs/by-name/an/angr-management/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "angr-management";
+  version = "9.2.137";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "angr-management";
+    rev = "v${version}";
+    hash = "sha256-2ZKCTgQUcCSmg1/tm8n+3IfDw6Eey4reYgyWYlc7+4w=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies =
+    with python3.pkgs;
+    (
+      [
+        # requirements from setup.cfg
+        pyside6
+        pyside6-qtads
+        qtawesome
+        qtpy
+        angr
+        bidict
+        ipython
+        pyqodeng
+        requests
+        tomlkit
+        thefuzz
+        binsync
+        rpyc
+        # requirements from setup.cfg -- vendorized qtconsole package
+        traitlets
+        jupyter-core
+        jupyter-client
+        pygments
+        ipykernel
+        pyzmq
+        packaging
+      ]
+      ++ angr.optional-dependencies.AngrDB
+      ++ requests.optional-dependencies.socks
+    );
+
+  pythonImportsCheck = [ "angrmanagement" ];
+
+  meta = {
+    description = "The official angr GUI";
+    homepage = "https://github.com/angr/angr-management";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ scoder12 ];
+    mainProgram = "angr-management";
+  };
+}
