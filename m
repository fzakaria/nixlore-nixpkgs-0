From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Fri, 25 Jul 2025 09:28:35 +0000
Message-ID: <427228.r3054747408@nixpkgs.nixlore.dev>
In-Reply-To: <427228@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#pullrequestreview-3054747408
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've been testing this, and it seems to work, finally.

Here's my last change request, as a git patch:

```diff
diff --git i/pkgs/by-name/sn/sncli/package.nix w/pkgs/by-name/sn/sncli/package.nix
index 264469ba6528..6cf09230b69e 100644
--- i/pkgs/by-name/sn/sncli/package.nix
+++ w/pkgs/by-name/sn/sncli/package.nix
@@ -1,8 +1,7 @@
 {
-  fetchFromGitHub,
   lib,
   python3Packages,
-  ...
+  fetchFromGitHub,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "sncli";
@@ -16,13 +15,12 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-Ldm8oQdJvZXjD2ZdnkK+HZjMkbDXGkJSkai3iuhNziw";
   };
 
-  build-system = [ python3Packages.setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
-    urwid
     requests
     simperium3
-    setuptools
+    urwid
   ];
 
   pythonImportsCheck = [ "simplenote_cli" ];
diff --git i/pkgs/development/python-modules/simperium3/default.nix w/pkgs/development/python-modules/simperium3/default.nix
index bb051eca4481..0943fa5cc5eb 100644
--- i/pkgs/development/python-modules/simperium3/default.nix
+++ w/pkgs/development/python-modules/simperium3/default.nix
@@ -4,7 +4,6 @@
   requests,
   setuptools,
   fetchPypi,
-  ...
 }:
 buildPythonPackage rec {
   pname = "Simperium3";
```
