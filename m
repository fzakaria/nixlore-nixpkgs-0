From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rns: workaround to add missing `lxmf` dependency
Date: Thu, 04 Jun 2026 18:57:13 +0000
Message-ID: <527964.c4625208536@nixpkgs.nixlore.dev>
In-Reply-To: <527964@nixpkgs.nixlore.dev>
References: <527964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527964#issuecomment-4625208536
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to make sure and I got this:

```
       > Successfully managed to find version 1.3.4 in the output of the command /nix/store/hg8svp30zjd9dqr8qr8avndj91w0w6dc-python3.13-rns-1.3.4/bin/rncp --version
       > rncp 1.3.4
       > Finished versionCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Found duplicated packages in closure for dependency 'rns':
       >   rns 1.3.4 (/nix/store/hg8svp30zjd9dqr8qr8avndj91w0w6dc-python3.13-rns-1.3.4)
       >     dependency chain:
       >       this derivation: /nix/store/hg8svp30zjd9dqr8qr8avndj91w0w6dc-python3.13-rns-1.3.4
       >   rns 1.3.4 (/nix/store/9xszqlbv1461mvdi7cqdghmkmjxpzx8p-python3.13-rns-1.3.4)
       >     dependency chain:
       >       this derivation: /nix/store/hg8svp30zjd9dqr8qr8avndj91w0w6dc-python3.13-rns-1.3.4
       >       ...depending on: /nix/store/jbzi0z9ssvhr8bvhvzk1z2d1bqa8dpin-python3.13-lxmf-1.0.1
       >       ...depending on: /nix/store/9xszqlbv1461mvdi7cqdghmkmjxpzx8p-python3.13-rns-1.3.4
```

Here's the diff:

```diff
--- a/pkgs/by-name/rn/rns/package.nix
+++ b/pkgs/by-name/rn/rns/package.nix@@ -1,15 +1,10 @@
 {
+  lib,
   python3Packages,
 }:
-let
-  rns = python3Packages.toPythonApplication python3Packages.rns;
-in
-rns.overridePythonAttrs (finalAttrs: {
-  postFixup =
-    let
-      pythonPath = (finalAttrs.dependencies or [ ]) ++ [ python3Packages.lxmf ];
-    in
-    ''
-      wrapPythonProgramsIn "$out/bin" "${toString pythonPath}"
-    '';-})
+
+python3Packages.toPythonApplication (
+  python3Packages.rns.overridePythonAttrs (old: {
+    dependencies = old.dependencies ++ lib.concatAttrValues old.optional-dependencies;
+  })
+)
diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index 2ab0dc3489..be01558366 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   netifaces,
   pyserial,
+  lxmf,
   replaceVars,
   setuptools,
   versionCheckHook,
@@ -40,6 +41,10 @@
     pyserial
   ];
 
+  optional-dependencies = {
+    lxmf = [ lxmf ];
+  };
+
   pythonImportsCheck = [ "RNS" ];
 
   nativeCheckInputs = [ versionCheckHook ];
```
