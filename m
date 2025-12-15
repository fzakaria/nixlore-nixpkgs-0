From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treewide(python): replace invalid syntax substitutions
Date: Mon, 15 Dec 2025 14:53:23 +0000
Message-ID: <471048.patch.f27527804483@nixpkgs.nixlore.dev>
In-Reply-To: <471048@nixpkgs.nixlore.dev>
References: <471048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471048/commits/f2752780448326fd950668810aed7a5add31d913
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/taskserver/helper-tool.py       | 2 +-
 .../python/tests/test_environments/test_python.py           | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/taskserver/helper-tool.py b/nixos/modules/services/misc/taskserver/helper-tool.py
index b1eebb07686b..23b5b1cb0a3c 100644
--- a/nixos/modules/services/misc/taskserver/helper-tool.py
+++ b/nixos/modules/services/misc/taskserver/helper-tool.py
@@ -13,7 +13,7 @@ from tempfile import NamedTemporaryFile
 
 import click
 
-IS_AUTO_CONFIG = @isAutoConfig@ # NOQA
+IS_AUTO_CONFIG = "@isAutoConfig@" == "True"
 CERTTOOL_COMMAND = "@certtool@"
 CERT_BITS = "@certBits@"
 CLIENT_EXPIRATION = "@clientExpiration@"
diff --git a/pkgs/development/interpreters/python/tests/test_environments/test_python.py b/pkgs/development/interpreters/python/tests/test_environments/test_python.py
index 0302ae1a6f0b..a9537bafd0a7 100644
--- a/pkgs/development/interpreters/python/tests/test_environments/test_python.py
+++ b/pkgs/development/interpreters/python/tests/test_environments/test_python.py
@@ -17,9 +17,9 @@ ENV = "@environment@"
 INTERPRETER = "@interpreter@"
 PYTHON_VERSION = "@pythonVersion@"
 
-IS_VIRTUALENV = @is_virtualenv@
-IS_VENV = @is_venv@
-IS_NIXENV = @is_nixenv@
+IS_VIRTUALENV = "@is_virtualenv@" == "True"
+IS_VENV = "@is_venv@" == "True"
+IS_NIXENV = "@is_nixenv@" == "True"
 IS_PYPY = platform.python_implementation() == "PyPy"
 
 
