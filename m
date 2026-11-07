From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] amethyst-mod-manager{,-unfree}: 2.6.1 -> 2.6.2, format, unfree no auto update, versionCheckHook, add maintainer, system sqlite
Date: Sat, 07 Nov 2026 12:10:46 +0000
Message-ID: <584263.r5812112983@nixpkgs.nixlore.dev>
In-Reply-To: <584263@nixpkgs.nixlore.dev>
References: <584263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584263#pullrequestreview-5812112983
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good.

I submitted a change upstream to check for version info, so please add this:

``` diff
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -19,6 +19,7 @@
   rustPlatform,
   umu-launcher,
   util-linux,
+  versionCheckHook,
   vgmstream,
   winetricks,
   xdg-utils,
@@ -73,9 +74,6 @@
     qt6.qtbase
   ];
 
-  # no tests
-  doCheck = false;
-
   postFixup = ''
     makeWrapperArgs+=(
         --prefix PYTHONPATH : "$program_PYTHONPATH"
@@ -127,6 +125,11 @@
     "run_qt"
   ];
 
+  # no upstream tests; only run the version check
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/amethyst-mod-manager-cli";
+  versionCheckProgramArg = "--version";
+
   runtimeInputs = [
     _7zz
     bash

```

Also please add me to maintainers, and ensure the automation/AI policy is checked. Thanks.
