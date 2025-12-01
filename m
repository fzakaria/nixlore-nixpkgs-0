From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bugwarrior: migrate to by-name
Date: Mon, 01 Dec 2025 17:28:37 +0000
Message-ID: <466887.patch.bf1e253c1922@nixpkgs.nixlore.dev>
In-Reply-To: <466887@nixpkgs.nixlore.dev>
References: <466887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466887/commits/bf1e253c1922902054a4d3ee1db6822b08f2d7bf
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bugwarrior/package.nix        | 52 ++++++++++++++
 .../python-modules/bugwarrior/default.nix     | 68 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 52 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/bu/bugwarrior/package.nix
 delete mode 100644 pkgs/development/python-modules/bugwarrior/default.nix

diff --git a/pkgs/by-name/bu/bugwarrior/package.nix b/pkgs/by-name/bu/bugwarrior/package.nix
new file mode 100644
index 000000000000..f9b8271456f7
--- /dev/null
+++ b/pkgs/by-name/bu/bugwarrior/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "bugwarrior";
+  version = "2.0.0";
+  pyproject = true;
+  disabled = python3Packages.pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-blTKtNfhTZyJHwIOq1P7HjtEmNnz/bL6dWr402veNm4=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
+    python3Packages.setuptools
+    python3Packages.twiggy
+    python3Packages.requests
+    python3Packages.offtrac
+    python3Packages.python-bugzilla
+    python3Packages.taskw
+    python3Packages.python-dateutil
+    python3Packages.pytz
+    python3Packages.keyring
+    python3Packages.six
+    python3Packages.jinja2
+    python3Packages.pycurl
+    python3Packages.dogpile-cache
+    python3Packages.lockfile
+    python3Packages.click
+    python3Packages.pyxdg
+    python3Packages.jira
+    python3Packages.pydantic
+    python3Packages.tomli
+  ];
+
+  # for the moment oauth2client <4.0.0 and megaplan>=1.4 are missing for running the test suite.
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/GothenburgBitFactory/bugwarrior";
+    description = "Sync github, bitbucket, bugzilla, and trac issues with taskwarrior";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.pierron ];
+  };
+}
diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
deleted file mode 100644
index 6510ce721f6c..000000000000
--- a/pkgs/development/python-modules/bugwarrior/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
-  setuptools,
-  twiggy,
-  requests,
-  offtrac,
-  python-bugzilla,
-  taskw,
-  python-dateutil,
-  pytz,
-  keyring,
-  six,
-  jinja2,
-  pycurl,
-  dogpile-cache,
-  lockfile,
-  click,
-  pyxdg,
-  future,
-  jira,
-}:
-
-buildPythonPackage rec {
-  pname = "bugwarrior";
-  version = "1.8.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f024c29d2089b826f05481cace33a62aa984f33e98d226f6e41897e6f11b3f51";
-  };
-
-  propagatedBuildInputs = [
-    setuptools
-    twiggy
-    requests
-    offtrac
-    python-bugzilla
-    taskw
-    python-dateutil
-    pytz
-    keyring
-    six
-    jinja2
-    pycurl
-    dogpile-cache
-    lockfile
-    click
-    pyxdg
-    future
-    jira
-  ];
-
-  # for the moment oauth2client <4.0.0 and megaplan>=1.4 are missing for running the test suite.
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://github.com/GothenburgBitFactory/bugwarrior";
-    description = "Sync github, bitbucket, bugzilla, and trac issues with taskwarrior";
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ pierron ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6051daa09f6a..391654da8aa8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2273,8 +2273,6 @@ self: super: with self; {
 
   bugsnag = callPackage ../development/python-modules/bugsnag { };
 
-  bugwarrior = callPackage ../development/python-modules/bugwarrior { };
-
   buienradar = callPackage ../development/python-modules/buienradar { };
 
   build = callPackage ../development/python-modules/build { };
