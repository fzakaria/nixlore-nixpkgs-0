From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: 1.7.2 -> 1.8.1
Date: Sat, 07 Nov 2026 10:29:37 +0000
Message-ID: <562969.c6705635591@nixpkgs.nixlore.dev>
In-Reply-To: <562969@nixpkgs.nixlore.dev>
References: <562969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562969#issuecomment-6705635591
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this also broke the compilation of `python314Packages.dtschema` @mdaniels5757. From what I can see, their move to meson-python means that our python doesn't correctly find the module. I tried this, just to put the files in the proper subdirectory that it might suspect, but that didn't work. Do you have thoughts? 

```diff
diff --git a/pylibfdt/meson.build b/pylibfdt/meson.build
index b13d802..5ae39a8 100644
--- a/pylibfdt/meson.build
+++ b/pylibfdt/meson.build
@@ -3,7 +3,7 @@ libfdt_c = custom_target(
   input: 'libfdt.i',
   output: ['libfdt.c', 'libfdt.py'],
   install: true,
-  install_dir: [false, py.get_install_dir(pure: false)],
+  install_dir: [false, py.get_install_dir(pure: false) / 'pylibfdt'],
   command: [swig, '-python', '-I'+meson.current_source_dir() / '../libfdt', '-o', '@OUTPUT0@', '@INPUT@']
 )
 
@@ -18,4 +18,5 @@ pylibfdt = py.extension_module(
   c_args: ['-DPY_SSIZE_T_CLEAN'] + nowarn_gen,
   dependencies: [libfdt_dep, py.dependency()],
   install: true,
+  subdir: 'pylibfdt',
 )
 ```
 
 Specifically, the error is:
 ```raw
--- snip ---
adding 'dtschema-2026.6.dist-info/entry_points.txt'
adding 'dtschema-2026.6.dist-info/top_level.txt'
adding 'dtschema-2026.6.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built dtschema-2026.6-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dtschema-2026.6-py3-none-any.whl
  - pylibfdt not installed
 ```
