From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] meson: don't set postPatch at all if not using PyPy
Date: Mon, 03 Aug 2026 00:20:48 +0000
Message-ID: <548621.patch.ef3d7e646a5c@nixpkgs.nixlore.dev>
In-Reply-To: <548621@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621/commits/ef3d7e646a5c29ddfbbcadf7137f46977174c39f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer this formatting, I think.
---
 pkgs/by-name/me/meson/package.nix | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index a1fb24f1c0db..7eeee851086e 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -70,22 +70,18 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ./007-freebsd-pkgconfig-path.patch
   ];
 
-  postPatch =
-    if python3.isPyPy then
-      ''
-        substituteInPlace mesonbuild/modules/python.py \
-          --replace-fail "PythonExternalProgram('python3', mesonlib.python_command" \
-                         "PythonExternalProgram('${python3.meta.mainProgram}', mesonlib.python_command"
-        substituteInPlace mesonbuild/modules/python3.py \
-          --replace-fail "state.environment.lookup_binary_entry(mesonlib.MachineChoice.HOST, 'python3'" \
-                         "state.environment.lookup_binary_entry(mesonlib.MachineChoice.HOST, '${python3.meta.mainProgram}'"
-        substituteInPlace "test cases"/*/*/*.py "test cases"/*/*/*/*.py \
-          --replace-quiet '#!/usr/bin/env python3' '#!/usr/bin/env pypy3' \
-          --replace-quiet '#! /usr/bin/env python3' '#!/usr/bin/env pypy3'
-        chmod +x "test cases"/*/*/*.py "test cases"/*/*/*/*.py
-      ''
-    else
-      null;
+  ${if python3.isPyPy then "postPatch" else null} = ''
+    substituteInPlace mesonbuild/modules/python.py \
+      --replace-fail "PythonExternalProgram('python3', mesonlib.python_command" \
+                      "PythonExternalProgram('${python3.meta.mainProgram}', mesonlib.python_command"
+    substituteInPlace mesonbuild/modules/python3.py \
+      --replace-fail "state.environment.lookup_binary_entry(mesonlib.MachineChoice.HOST, 'python3'" \
+                      "state.environment.lookup_binary_entry(mesonlib.MachineChoice.HOST, '${python3.meta.mainProgram}'"
+    substituteInPlace "test cases"/*/*/*.py "test cases"/*/*/*/*.py \
+      --replace-quiet '#!/usr/bin/env python3' '#!/usr/bin/env pypy3' \
+      --replace-quiet '#! /usr/bin/env python3' '#!/usr/bin/env pypy3'
+    chmod +x "test cases"/*/*/*.py "test cases"/*/*/*/*.py
+  '';
 
   build-system = [ python3.pkgs.setuptools ];
 
