From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calendar-cli: 1.0.2 -> 1.0.3
Date: Mon, 29 Jun 2026 04:29:48 +0000
Message-ID: <536529.patch.49aa4cb89d0f@nixpkgs.nixlore.dev>
In-Reply-To: <536529@nixpkgs.nixlore.dev>
References: <536529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536529/commits/49aa4cb89d0f70106f653f37a594868eba955534
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pycalendar/calendar-cli/compare/v1.0.2...v1.0.3

Changelog: https://github.com/pycalendar/calendar-cli/releases/tag/v1.0.3
---
 pkgs/by-name/ca/calendar-cli/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ca/calendar-cli/package.nix b/pkgs/by-name/ca/calendar-cli/package.nix
index 78399f5cfd44..6da8f19570e0 100644
--- a/pkgs/by-name/ca/calendar-cli/package.nix
+++ b/pkgs/by-name/ca/calendar-cli/package.nix
@@ -12,29 +12,25 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "calendar-cli";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pycalendar";
     repo = "calendar-cli";
-    # https://github.com/pycalendar/calendar-cli/pull/113#issuecomment-3977892432
-    tag = "v0.15.0";
-    hash = "sha256-P6ClvX6C5VargAvudgSvBwObIUouTRg7SQ62KxhcKiE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5qPBHwOPW/HsmO/jBMyq6ROb23JYfJ/XLWmHwgb5kPY=";
   };
 
   postPatch = ''
-    substituteInPlace calendar_cli/metadata.py \
-      --replace-fail '"version": "1.0.1"' '"version": "${finalAttrs.version}"'
-
     patchShebangs tests
     substituteInPlace tests/test_calendar-cli.sh \
-      --replace-fail "../bin/calendar-cli.py" "$out/bin/calendar-cli" \
-      --replace-fail "../bin/calendar-cli" "$out/bin/calendar-cli"
+      --replace-fail "../bin/calendar-cli.py" "$out/bin/calendar-cli"
   '';
 
   build-system = with python3.pkgs; [
-    setuptools
+    hatch-vcs
+    hatchling
   ];
 
   dependencies = with python3.pkgs; [
@@ -45,7 +41,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     tzlocal
     click
     six
-    urllib3
     vobject
   ];
 
