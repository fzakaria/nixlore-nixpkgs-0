From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python3Packages.ixxy-email-logger: init at 0-unstable-2026-10-06
Date: Wed, 11 Nov 2026 18:15:39 +0000
Message-ID: <586836.patch.4ccdd5c6b597@nixpkgs.nixlore.dev>
In-Reply-To: <586836@nixpkgs.nixlore.dev>
References: <586836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586836/commits/4ccdd5c6b597a6c8871ecf02f4032568606f5d4f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ixxy-email-logger/default.nix             | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/ixxy-email-logger/default.nix

diff --git a/pkgs/development/python-modules/ixxy-email-logger/default.nix b/pkgs/development/python-modules/ixxy-email-logger/default.nix
new file mode 100644
index 000000000000..b697ae4bf701
--- /dev/null
+++ b/pkgs/development/python-modules/ixxy-email-logger/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  django,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "ixxy-email-logger";
+  version = "0-unstable-2026-10-06";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Ixxy-Open-Source";
+    repo = "ixxy-email-logger";
+    rev = "8bb92cf85b2b12f1eb5e32a5c7ba99c425420fa8";
+    hash = "sha256-p4HBl7C4AndF+2HjdpWn4iWGi7jHX16aQk9g6Bf8tZE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    django
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    python -c "
+    import sys
+    from django.conf import settings
+    from django.core.management import execute_from_command_line
+
+    settings.configure(
+        DATABASES={'default': {'ENGINE': 'django.db.backends.sqlite3', 'NAME': ':memory:'}},
+        INSTALLED_APPS=('email_logger',),
+        SECRET_KEY='foobar',
+    )
+    execute_from_command_line(['manage.py', 'test', 'email_logger'])
+    "
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "email_logger"
+  ];
+
+  meta = {
+    description = "Email logger for Django";
+    homepage = "https://github.com/Ixxy-Open-Source/ixxy-email-logger";
+    license = lib.licenses.asl20;
+    teams = with lib.teams; [ ngi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d88f8c131c28..7251de123642 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8820,6 +8820,8 @@ self: super: with self; {
 
   ixia = callPackage ../development/python-modules/ixia { };
 
+  ixxy-email-logger = callPackage ../development/python-modules/ixxy-email-logger { };
+
   j2lint = callPackage ../development/python-modules/j2lint { };
 
   jack-client = callPackage ../development/python-modules/jack-client { };
