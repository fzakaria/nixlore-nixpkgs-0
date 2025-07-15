From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sat-tmp: init at 0.8.0
Date: Tue, 15 Jul 2025 03:54:06 +0000
Message-ID: <425287.patch.12490608aec0@nixpkgs.nixlore.dev>
In-Reply-To: <425287@nixpkgs.nixlore.dev>
References: <425287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425287/commits/12490608aec068f9dddd0cbc704181659ad11a77
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/sat-tmp/default.nix        | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/sat-tmp/default.nix

diff --git a/pkgs/development/python-modules/sat-tmp/default.nix b/pkgs/development/python-modules/sat-tmp/default.nix
new file mode 100644
index 000000000000..f055189c2ea9
--- /dev/null
+++ b/pkgs/development/python-modules/sat-tmp/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchhg,
+  setuptools,
+  wokkel,
+}:
+
+buildPythonPackage rec {
+  pname = "sat-tmp";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchhg {
+    url = "https://repos.goffi.org/sat_tmp";
+    rev = "v${version}";
+    hash = "sha256-CEy0/eaPK0nHzsiJq3m7edNyxzAhfwBaNhFhLS0azOw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ wokkel ];
+
+  # Taken from import_test.py
+  pythonImportsCheck = [
+    "sat_tmp.wokkel.pubsub"
+    "sat_tmp.wokkel.rsm"
+    "sat_tmp.wokkel.mam"
+  ];
+
+  # no pytest tests exist
+
+  meta = {
+    description = "Libervia temporary third party patches";
+    longDescription = ''
+      This module is used by Libervia project (formerly “Salut à Toi”) project to patch third party modules
+      when the patches are not yet available upstream. Patches are removed from this module once merged upstream.
+    '';
+    homepage = "https://libervia.org";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+    teams = [ lib.teams.ngi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a5613fb2c2f5..0330cbc71c71 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15929,6 +15929,8 @@ self: super: with self; {
 
   sasmodels = callPackage ../development/python-modules/sasmodels { };
 
+  sat-tmp = callPackage ../development/python-modules/sat-tmp { };
+
   satel-integra = callPackage ../development/python-modules/satel-integra { };
 
   sbom2dot = callPackage ../development/python-modules/sbom2dot { };
