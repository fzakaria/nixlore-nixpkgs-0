From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plann: init at 1.3.0
Date: Wed, 18 Nov 2026 08:03:12 +0000
Message-ID: <589805.patch.bd7d0b087bd3@nixpkgs.nixlore.dev>
In-Reply-To: <589805@nixpkgs.nixlore.dev>
References: <589805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589805/commits/bd7d0b087bd31f4bcf02b5fd88f0deb97583c711
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 pkgs/by-name/pl/plann/package.nix | 75 +++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/pl/plann/package.nix

diff --git a/pkgs/by-name/pl/plann/package.nix b/pkgs/by-name/pl/plann/package.nix
new file mode 100644
index 000000000000..e1e81efd6f2b
--- /dev/null
+++ b/pkgs/by-name/pl/plann/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+
+  # tests
+  xandikos,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "plann";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PyCalendar";
+    repo = "plann";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-guZBzrI0OUt7SvDcVlyol7/8iti8uG4RjnOFyMHxR9w=";
+  };
+
+  build-system = with python3Packages; [
+    click
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    caldav
+    calendaring-config
+    click
+    dateparser
+    icalendar
+    icalendar-searcher
+    python-dateutil
+    pyyaml
+    sortedcontainers
+  ];
+
+  optional-dependencies = with python3Packages; {
+    dev = [
+      deptry
+      niquests
+      pytest-cov
+    ];
+  };
+
+  pythonImportsCheck = [
+    "plann"
+  ];
+
+  # required for tests to start the xandikos server under darwin
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = with python3Packages; [
+    aiohttp
+    pytest-cov-stub
+    pytestCheckHook
+    xandikos
+  ];
+
+  meta = {
+    description = "Command-line interface to calendars";
+    longDescription = ''
+      Plann is a command-line CalDAV client, making it possible to add calendar
+      events, browse an agenda and do task management.
+    '';
+    homepage = "https://github.com/PyCalendar/plann";
+    changelog = "https://github.com/PyCalendar/plann/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    mainProgram = "plann";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
