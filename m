From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pypy3Packages.meson: fix postPatch
Date: Thu, 26 Feb 2026 18:17:05 +0000
Message-ID: <494447.patch.6517fae64e6b@nixpkgs.nixlore.dev>
In-Reply-To: <494447@nixpkgs.nixlore.dev>
References: <494447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494447/commits/6517fae64e6b483e510f46db6d0f970f1fbdcf84
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 4f48831753c4..edd39a451200 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -72,11 +72,11 @@ python3.pkgs.buildPythonApplication rec {
     if python3.isPyPy then
       ''
         substituteInPlace mesonbuild/modules/python.py \
-          --replace-fail "PythonExternalProgram('python3', mesonlib.python_command)" \
-                         "PythonExternalProgram('${python3.meta.mainProgram}', mesonlib.python_command)"
+          --replace-fail "PythonExternalProgram('python3', mesonlib.python_command" \
+                         "PythonExternalProgram('${python3.meta.mainProgram}', mesonlib.python_command"
         substituteInPlace mesonbuild/modules/python3.py \
-          --replace-fail "state.environment.lookup_binary_entry(mesonlib.MachineChoice.HOST, 'python3')" \
-                         "state.environment.lookup_binary_entry(mesonlib.MachineChoice.HOST, '${python3.meta.mainProgram}')"
+          --replace-fail "state.environment.lookup_binary_entry(mesonlib.MachineChoice.HOST, 'python3'" \
+                         "state.environment.lookup_binary_entry(mesonlib.MachineChoice.HOST, '${python3.meta.mainProgram}'"
         substituteInPlace "test cases"/*/*/*.py "test cases"/*/*/*/*.py \
           --replace-quiet '#!/usr/bin/env python3' '#!/usr/bin/env pypy3' \
           --replace-quiet '#! /usr/bin/env python3' '#!/usr/bin/env pypy3'
@@ -141,6 +141,8 @@ python3.pkgs.buildPythonApplication rec {
       ++ lib.optionals python3.isPyPy [
         # fails for unknown reason
         "test cases/python/4 custom target depends extmodule"
+        # we patch the path to the binary...
+        "test cases/common/26 find program"
       ]
     ))
     ++ [
