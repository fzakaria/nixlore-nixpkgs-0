From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.icalendar-searcher: init at 1.0.3
Date: Sun, 07 Dec 2025 17:12:38 +0000
Message-ID: <468730.patch.b4e7227802ef@nixpkgs.nixlore.dev>
In-Reply-To: <468730@nixpkgs.nixlore.dev>
References: <468730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468730/commits/b4e7227802efddadc8e4e632bade0dc86fd52b89
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../icalendar-searcher/default.nix            | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/icalendar-searcher/default.nix

diff --git a/pkgs/development/python-modules/icalendar-searcher/default.nix b/pkgs/development/python-modules/icalendar-searcher/default.nix
new file mode 100644
index 000000000000..7f74cb63aa2c
--- /dev/null
+++ b/pkgs/development/python-modules/icalendar-searcher/default.nix
@@ -0,0 +1,53 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  icalendar,
+  lib,
+  poetry-core,
+  poetry-dynamic-versioning,
+  pyicu,
+  pytestCheckHook,
+  recurring-ical-events,
+}:
+
+buildPythonPackage rec {
+  pname = "icalendar-searcher";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-caldav";
+    repo = "icalendar-searcher";
+    tag = "v${version}";
+    hash = "sha256-RwWm41+7AyoqwVGBaa+50ljUILJG5kCD4LMsULWjVEM=";
+  };
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = [
+    icalendar
+    recurring-ical-events
+  ];
+
+  optional-dependencies = {
+    collation = [ pyicu ];
+  };
+
+  pythonImportsCheck = [ "icalendar_searcher" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
+
+  meta = {
+    changelog = "https://github.com/python-caldav/icalendar-searcher/blob/${src.tag}/CHANGELOG.md";
+    description = "Search, filter and sort iCalendar components";
+    homepage = "https://github.com/python-caldav/icalendar-searcher";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2261142b1fca..2faefa9cdfca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7093,6 +7093,8 @@ self: super: with self; {
 
   icalendar-compatibility = callPackage ../development/python-modules/icalendar-compatibility { };
 
+  icalendar-searcher = callPackage ../development/python-modules/icalendar-searcher { };
+
   icalevents = callPackage ../development/python-modules/icalevents { };
 
   icdiff = callPackage ../development/python-modules/icdiff { };
