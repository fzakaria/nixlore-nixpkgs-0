From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.caldav_2: drop
Date: Wed, 07 Oct 2026 16:30:25 +0000
Message-ID: <571402.patch.179e60c9d5bf@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/179e60c9d5bfd73d9fc373b1364f2291f01af578
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last consumer migrated off, so bye bye.
---
 pkgs/development/python-modules/caldav/2.nix | 85 --------------------
 pkgs/top-level/python-aliases.nix            |  1 +
 pkgs/top-level/python-packages.nix           |  2 -
 3 files changed, 1 insertion(+), 87 deletions(-)
 delete mode 100644 pkgs/development/python-modules/caldav/2.nix

diff --git a/pkgs/development/python-modules/caldav/2.nix b/pkgs/development/python-modules/caldav/2.nix
deleted file mode 100644
index f96cff3b0806..000000000000
--- a/pkgs/development/python-modules/caldav/2.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  buildPythonPackage,
-  dnspython,
-  fetchFromGitHub,
-  hatch-vcs,
-  hatchling,
-  icalendar,
-  icalendar-searcher,
-  lib,
-  lxml,
-  manuel,
-  niquests,
-  proxy-py,
-  pyfakefs,
-  pytest-asyncio,
-  pytestCheckHook,
-  python,
-  python-dateutil,
-  pyyaml,
-  radicale,
-  recurring-ical-events,
-  toPythonModule,
-  tzlocal,
-  vobject,
-  writableTmpDirAsHomeHook,
-}:
-
-buildPythonPackage rec {
-  pname = "caldav";
-  version = "2.2.6";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "python-caldav";
-    repo = "caldav";
-    tag = "v${version}";
-    hash = "sha256-xtxWDlYESIwkow/YdjaUAkJ/x2jdUyhqfSRycJVLncY=";
-  };
-
-  build-system = [
-    hatch-vcs
-    hatchling
-  ];
-
-  dependencies = [
-    dnspython
-    lxml
-    niquests
-    icalendar
-    icalendar-searcher
-    recurring-ical-events
-    python-dateutil
-    pyyaml
-  ];
-
-  pythonImportsCheck = [ "caldav" ];
-
-  nativeCheckInputs = [
-    manuel
-    proxy-py
-    pyfakefs
-    pytestCheckHook
-    (toPythonModule (radicale.override { python3 = python; }))
-    tzlocal
-    vobject
-    writableTmpDirAsHomeHook
-  ];
-
-  disabledTests = [
-    # test contacts CalDAV servers on the internet
-    "test_rfc8764_test_conf"
-    # succeeds with Xandikos but fails with Radicale
-    "testConfigfile"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = {
-    changelog = "https://github.com/python-caldav/caldav/blob/${src.tag}/CHANGELOG.md";
-    description = "CalDAV (RFC4791) client library";
-    homepage = "https://github.com/python-caldav/caldav";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b4aa4346970b..e1fdc81c10c0 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -154,6 +154,7 @@ mapAliases {
   bumpfontversion = throw "'bumpfontversion' has been removed as its no longer used"; # added 2026-08-09
   bunch = throw "bunch has been removed as it is unmaintained since inception"; # added 2025-05-31
   bz2file = throw "'bz2file' has beem removed, as it was not longed maintained upstream since 2020"; # added 2025-08-26
+  caldav_2 = throw "'caldav_2' has been removed, use 'caldav' instead."; # added 2026-10-07
   calysto-scheme = throw "'calysto-scheme' has been removed as it is no longer maintained upstream"; # Added 2026-01-31
   can = throw "'can' has been renamed to/replaced by 'python-can'"; # Converted to throw 2025-10-29
   capa = flare-capa; # added 2026-09-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a5bfce65067d..23023cc21ee6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2851,8 +2851,6 @@ self: super: with self; {
 
   caldav = callPackage ../development/python-modules/caldav { };
 
-  caldav_2 = callPackage ../development/python-modules/caldav/2.nix { };
-
   callee = callPackage ../development/python-modules/callee { };
 
   calmjs = callPackage ../development/python-modules/calmjs { };
