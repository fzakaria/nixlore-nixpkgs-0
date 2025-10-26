From: "Jakob Getz" <jakob@getz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add cs50
Date: Sun, 26 Oct 2025 10:44:01 +0000
Message-ID: <455781.patch.8332e0b520a7@nixpkgs.nixlore.dev>
In-Reply-To: <455781@nixpkgs.nixlore.dev>
References: <455781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455781/commits/8332e0b520a7fbbb6340b1328ddbb3fc2b14bc81
X-GitHub-Login: jakobgetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cs50/default.nix           | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/cs50/default.nix

diff --git a/pkgs/development/python-modules/cs50/default.nix b/pkgs/development/python-modules/cs50/default.nix
new file mode 100644
index 000000000000..61be2c9a0f3e
--- /dev/null
+++ b/pkgs/development/python-modules/cs50/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mysqlclient,
+  psycopg2-binary,
+  pgloader,
+  pkg-config,
+  postgresql,
+  setuptools,
+  flask,
+  sqlalchemy,
+  sqlparse,
+  termcolor
+}:
+buildPythonPackage rec {
+  pname = "cs50";
+  version = "9.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cs50";
+    repo = "python-cs50";
+    tag = "v${version}";
+    hash = "sha256-g7ws5ikzLt2ciS0QTPTJDRAqePyYPDCYIpJuwnWHJNQ=";
+  };
+
+  build-system = [setuptools];
+
+  dependencies = [
+    mysqlclient
+    psycopg2-binary
+    pgloader
+    pkg-config
+    postgresql
+    flask
+    sqlalchemy
+    sqlparse
+    termcolor
+  ];
+
+  meta = {
+    description = "This is CS50's library for Python.";
+    homepage = "https://github.com/cs50/python-cs50";
+    changelog = "https://github.com/cs50/python-cs50/releases/tag/v${version}";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [jakobgetz];
+  };
+}
