From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.caldav_2: init at 2.2.6
Date: Wed, 04 Mar 2026 00:34:24 +0000
Message-ID: <496405.patch.db40e3f5c24f@nixpkgs.nixlore.dev>
In-Reply-To: <496405@nixpkgs.nixlore.dev>
References: <496405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496405/commits/db40e3f5c24fa5553f98da2f8f4d0ba00b3125e7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caldav/2.nix | 85 ++++++++++++++++++++
 pkgs/top-level/python-packages.nix           |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/caldav/2.nix

diff --git a/pkgs/development/python-modules/caldav/2.nix b/pkgs/development/python-modules/caldav/2.nix
new file mode 100644
index 000000000000..f96cff3b0806
--- /dev/null
+++ b/pkgs/development/python-modules/caldav/2.nix
@@ -0,0 +1,85 @@
+{
+  buildPythonPackage,
+  dnspython,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  icalendar,
+  icalendar-searcher,
+  lib,
+  lxml,
+  manuel,
+  niquests,
+  proxy-py,
+  pyfakefs,
+  pytest-asyncio,
+  pytestCheckHook,
+  python,
+  python-dateutil,
+  pyyaml,
+  radicale,
+  recurring-ical-events,
+  toPythonModule,
+  tzlocal,
+  vobject,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "caldav";
+  version = "2.2.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-caldav";
+    repo = "caldav";
+    tag = "v${version}";
+    hash = "sha256-xtxWDlYESIwkow/YdjaUAkJ/x2jdUyhqfSRycJVLncY=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    dnspython
+    lxml
+    niquests
+    icalendar
+    icalendar-searcher
+    recurring-ical-events
+    python-dateutil
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "caldav" ];
+
+  nativeCheckInputs = [
+    manuel
+    proxy-py
+    pyfakefs
+    pytestCheckHook
+    (toPythonModule (radicale.override { python3 = python; }))
+    tzlocal
+    vobject
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    # test contacts CalDAV servers on the internet
+    "test_rfc8764_test_conf"
+    # succeeds with Xandikos but fails with Radicale
+    "testConfigfile"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    changelog = "https://github.com/python-caldav/caldav/blob/${src.tag}/CHANGELOG.md";
+    description = "CalDAV (RFC4791) client library";
+    homepage = "https://github.com/python-caldav/caldav";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47db72e8d5be..3288394554b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2472,6 +2472,8 @@ self: super: with self; {
 
   caldav = callPackage ../development/python-modules/caldav { };
 
+  caldav_2 = callPackage ../development/python-modules/caldav/2.nix { };
+
   callee = callPackage ../development/python-modules/callee { };
 
   calmjs = callPackage ../development/python-modules/calmjs { };
